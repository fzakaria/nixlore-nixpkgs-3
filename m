From: "ivanovsaleksejs" <ivanovsaleksejs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.phpfpm.phpOptions is ignored
Date: Thu, 11 Jan 2018 13:24:47 +0000
Message-ID: <33741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33741
X-GitHub-Login: ivanovsaleksejs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Parameter services.phpfpm.phpOptions is ignored. According to documentation it supposed to append configuration options to php.ini file.

### Steps to reproduce

Add
`services.phpfpm.phpOptions = ''`
`  cgi.fix_pathinfo = 0;`
` '';`


to .nix file and build. Look for generated php.ini file - option is not set. Also this command
`$ php-fpm -i | grep pathinfo` outputs
>  cgi.fix_pathinfo => 1 => 1

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.75, NixOS, 17.09.2630.81373e421e8 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(aleksejs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33741
