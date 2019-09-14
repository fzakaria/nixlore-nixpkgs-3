From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Sat, 14 Sep 2019 11:16:08 +0000
Message-ID: <63613.c531471460@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-531471460
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By enabling the services the user has agreed. I guess it would be worth mentioning that in the documentation...

Does that work from a legal standpoint? 

Also, I have made two improvements so far

1. Don't just use `/tmp/success`, uses `$cpath/renewed`, plus it will delete it in the `preScript`
2. Bug where it would make acme-challenge dirs, if we used a `dnsProvider`.

Don't know the best way to apply them, or add them to the PR.. :)
```patch
--- acme.nix.bak	2019-09-14 13:11:59.084248039 +0200
+++ acme.nix	2019-09-14 13:16:50.411259892 +0200
@@ -213,7 +213,7 @@
                 lpath = "${cfg.directory}/${cert}";
                 rights = if data.allowKeysForGroup then "750" else "700";
                 renewHook = pkgs.writeScript "lego-renew-hook" ''
-                  touch /tmp/success
+                  touch ${cpath}/renewed
                 '';
                 globalOpts = optionals (!cfg.production) ["--server" "https://acme-staging-v02.api.letsencrypt.org/directory"]
                           ++ concatLists (mapAttrsToList (name: root: [ "--domains" name ]) data.extraDomains)
@@ -243,10 +243,13 @@
                     fi
                     chmod ${rights} '${cpath}'
                     chown -R '${data.user}:${data.group}' '${cpath}'
-                    ${optionalString (data.dnsProvider != null) ''
+                    ${optionalString (data.dnsProvider == null) ''
                       mkdir -p '${data.webroot}/.well-known/acme-challenge'
                       chown -R '${data.user}:${data.group}' '${data.webroot}/.well-known/acme-challenge'
                     ''}
+                    if [ -e ${cpath}/renewed ]; then
+                      rm ${cpath}/renewed
+                    fi
                   '';
                   script = ''
                     cd '${cpath}'
@@ -262,7 +265,7 @@
                   postStop = ''
                     cd '${cpath}'
 
-                    if [ -e /tmp/success ]; then
+                    if [ -e ${cpath}/renewed ]; then
                       cp .lego/certificates/${data.domain}.crt cert.pem
                       cp .lego/certificates/${data.domain}.issuer.crt chain.pem
                       cp .lego/certificates/${data.domain}.key key.pem
```

EDIT: Wrong patch
