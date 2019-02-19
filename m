From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: Elasticsearch command line utilities broken
Date: Tue, 19 Feb 2019 20:06:47 +0000
Message-ID: <56064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56064
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The command line utilities brought into scope by enabling  
```
   services.elasticsearch = {
     enable = true;
     package = pkgs.elasticsearch-oss;
   };
```
appear to be broken.

### Steps to reproduce
Enable `elasticsearch` as stated above. Run
```
$ elasticsearch-cli
You must set the ES_HOME var
$ ES_HOME=/var/lib/elasticsearch elasticsearch-cli
which: no java in (/root/bin:/run/wrappers/bin:/root/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/root/bin)
could not find java; set JAVA_HOME or ensure java is in PATH
```


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 19.03.git.203c0776170M (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166987.bc41317e243"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56064
