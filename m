From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 16 Dec 2026 14:14:57 +0000
Message-ID: <552103.c7773686163@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7773686163
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216141457.7inhSqbkETz9aU5rtRcDyejNmAtg7PvK6tXqhnzLMww@z>

On my journey to a fully provision-driven multi-domain Enterprise setup, another hurdle:

[The types `File` and `EnvironmentVariable` are not supported as secret variant for any objects referencing a `memberTenantId`](https://support.stalw.art/t/dnsserver-doesnt-accept-secret-of-type-file/2866). This limitation cannot be detected through schema validation, but will only be enforced at runtime. `Value` is the only secret variant left as option.

See also: [Restrictions on tenant-owned objects](https://support.stalw.art/t/dnsserver-doesnt-accept-secret-of-type-file/2866)

So the only way without having secrets ending up in the Nix store is to replace a placeholder in the NDJSON at runtime using `systemd-credsubst`, when `stalwart-cli apply …` runs.
```diff
From 86adb5a033aa1e1573f8403f96b6f844b7711618 Mon Sep 17 00:00:00 2001
From: Elias Probst <mail@eliasprobst.eu>
Date: Wed, 16 Dec 2026 00:39:39 +0100
Subject: [PATCH] nixos/stalwart.provision: use credential substitution in plan

When an object has a `tenantMemberId` set, it stops supporting secrets of
the types `File` and `EnvironmentVariable`, thereby making systemd-credentials
unsupported.

Since we still want to prevent secrets ending up in the Nix store or having to
rely on more complex external mechanisms or manual work, use `systemd-credsubst`
instead, which allows to template the NDJSON plan and to substitute the
placeholders with the values of the corresponding credentials before passing
the plan on to `stalwart-cli apply --stdin`.
---
 nixos/modules/services/mail/stalwart/provision.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
index d7d0dba1dcbcf5..82b082034bd9db 100644
--- a/nixos/modules/services/mail/stalwart/provision.nix
+++ b/nixos/modules/services/mail/stalwart/provision.nix
@@ -202,9 +202,11 @@ in
           ExecStart = pkgs.writeShellScript "stalwart-provision" ''
             while :; do
               for url in ${lib.join " " (map lib.escapeShellArg cfg.urls)}; do
-                if ${pkgs.curl}/bin/curl --fail $url/healthz/live &>/dev/null; then
+                if ${lib.getExe pkgs.curl} --fail $url/healthz/live &>/dev/null; then
                   echo "connection to $url succeeded, attempting to provision onto it"
-                  STALWART_URL=$url STALWART_PASSWORD=`systemd-creds cat ${stalwart.admin.username}` ${lib.getExe cfg.package} apply --file ${sorted}
+                  export STALWART_URL=$url
+                  export STALWART_PASSWORD=`systemd-creds cat ${stalwart.admin.username}`
+                  ${lib.getExe pkgs.systemd-credsubst} -i ${sorted} | ${lib.getExe cfg.package} apply --stdin
                   exit
                 fi
                 sleep 0.25
```
In my configuration, I use `credentialSecret` to render value/credential references into the plan:
```Nix
secret = credentialSecret config.services.stalwart.credentials "hetzner-dns-token.${domain}";
```
And `credentialSecret` is:
```Nix
credentialSecret =
    credentials: credentialName:
    if !(builtins.isAttrs credentials) then
      throw "credentialSecret: first argument must be an attribute set, got ${builtins.typeOf credentials}"
    else if !(builtins.isString credentialName) then
      throw "credentialSecret: second argument (attribute credentialName) must be a string, got ${builtins.typeOf credentialName}"
    else if !(builtins.hasAttr credentialName credentials) then
      throw "credentialSecret: attribute '${credentialName}' does not exist in the given attribute set"
    else if !(builtins.isString credentials.${credentialName}) then
      throw "credentialSecret: attribute '${credentialName}' must be a string, got ${builtins.typeOf credentials.${credentialName}}"
    else
      "\${${credentialName}}";
```
EDIT: the now obsolete, rather verbose solution is below - replaced with the usage of `systemd-credsubst` above.

~~So I set now `###CREDREF###<NAME_OF_CREDENTIAL>###CREDREF###` as value and using the code below, swap them out for their actual value at runtime before passing the NDJSON on to `stalwart-cli apply …` via STDIN.~~
```diff
diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
index d7d0dba1dcbcf..8e9987890121b 100644
--- a/nixos/modules/services/mail/stalwart/provision.nix
+++ b/nixos/modules/services/mail/stalwart/provision.nix
@@ -200,11 +200,44 @@ in
           # stalwart does not currently notify systemd that it has started
           # see https://github.com/stalwartlabs/stalwart/pull/2383
           ExecStart = pkgs.writeShellScript "stalwart-provision" ''
+            : "''${CREDENTIALS_DIRECTORY:?CREDENTIALS_DIRECTORY is not set}"
+
+            # Render the templated NDJSON and replace ##CREDREF##TOKEN##CREDREF## occurences with the
+            # content of $CREDENTIALS_DIRECTORY/$TOKEN.
+            # Emit the result on STDOUT.
+            function render() {
+              ${lib.getExe pkgs.gawk} -v dir="$CREDENTIALS_DIRECTORY" '
+                function slurp(p,   line, buf, r, n) {
+                  buf = ""; n = 0
+                  while ((r = (getline line < p)) > 0) {
+                    sub(/\r$/, "", line)
+                    buf = (n++ ? buf "\n" line : line)
+                  }
+                  if (r < 0) { printf("cannot read credential file: %s\n", p) > "/dev/stderr"; exit 1 }
+                  close(p)
+                  return buf
+                }
+                {
+                  out = ""; rest = $0
+                  while (match(rest, /##CREDREF##[^#]+##CREDREF##/)) {
+                    pre  = substr(rest, 1, RSTART - 1)
+                    m    = substr(rest, RSTART, RLENGTH)
+                    tok  = substr(m, 12, length(m) - 22)
+                    rest = substr(rest, RSTART + RLENGTH)
+                    out  = out pre slurp(dir "/" tok)
+                  }
+                  printf "%s%s\n", out, rest
+                }
+              ' ${sorted}
+            }
+
             while :; do
               for url in ${lib.join " " (map lib.escapeShellArg cfg.urls)}; do
                 if ${pkgs.curl}/bin/curl --fail $url/healthz/live &>/dev/null; then
                   echo "connection to $url succeeded, attempting to provision onto it"
-                  STALWART_URL=$url STALWART_PASSWORD=`systemd-creds cat ${stalwart.admin.username}` ${lib.getExe cfg.package} apply --file ${sorted}
+                  export STALWART_URL=$url
+                  export STALWART_PASSWORD=`systemd-creds cat ${stalwart.admin.username}`
+                  render  | ${lib.getExe cfg.package} apply --stdin
                   exit
                 fi
                 sleep 0.25
```
~~There might be a more elegant way, but that's what worked for me.~~

With a little more polish, this could be made a properly supported approach where a `Secret` would only have to reference a credential name and the provision module takes care of the rest.

Also, an `assert` could ensure no-one else runs into this issue again by implementing this check at evaluation time (no object referencing a `memberTenantId` has a secret of type `File` or `EnvironmentVariable`).
