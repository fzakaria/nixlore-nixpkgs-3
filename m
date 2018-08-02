From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tomcat: type specification for services.tomcat.webapps is too restrictive
Date: Thu, 02 Aug 2018 16:21:57 +0000
Message-ID: <44370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44370
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `services.tomcat.webapps` option is declared as "list of packages". To me, it seems too restrictive, since it prevents useful configurations where web applications are copied from some mutable location in the filesystem, like this: `services.tomcat.webapps = [ /deploy/testapps ];`. (Note that for tomcat's virtualHosts, the similar configurations are accepted and work fine just fine! I'm going to use them on my server.)

Moreover, the current type was possibly chosen without much thought: it was a part of the long commit https://github.com/NixOS/nixpkgs/commit/a04a7272aa38ada45e694281071b720d4abbd0df which mass-added type specifications.

My proposal is to change the type of `services.tomcat.webapps` from `types.listOf types.package` to `types.listOf types.path`.

### Steps to reproduce

```
  services.tomcat.enable = true;
  services.tomcat.webapps = [ /deploy/testapps ];
```

Right now, this kind of configuration produces an error:

```
error: The option value `services.tomcat.webapps.[definition 1-entry 1]' in `/etc/nixos/play.nix' is not of type `package'.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.03.133004.a1299c9951b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(paul): `""`
 - channels(root): `"nixos-18.03.133004.a1299c9951b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44370
