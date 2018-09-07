From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fonts.fontconfig.confPackages does not work for individual fonts
Date: Fri, 07 Sep 2018 15:55:54 +0000
Message-ID: <46323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46323
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.carlito` font comes with a handy `/etc/fonts/conf.d/30-calibri.conf` file that aliases calibri to carlito.
I tried to include that file in my system config by adding carlito in `fonts.fonts` (does not work) and in `fonts.fontconfig.confPackages` (does not work either).

So, to make this clear, the following excerpt does not work, and there is no other way to achieve my goal.

```nix
{ 
  fonts.fontconfig.confPackages = with pkgs; [ carlito ];
}
```

It turns out that fontconfig reads only `/etc/fonts/2.11/conf.d`, not `/etc/fonts/conf.d`.
I understand that there were very good reasons to version fontconfig, but we need to find a way to add individual font without requiring them to put their config in the right folder (which may change).
As a proof, the following code fixes my issue, but is not acceptable as a requirement on every users.

```nix
{
  fonts.fontconfig.confPackages = let
    workaround = font: pkgs.runCommand "${font.name}-alias" {} ''
          mkdir -p $out/etc/fonts/${pkgs.fontconfig.configVersion}
          ln -s ${font}/etc/fonts/conf.d $out/etc/fonts/${pkgs.fontconfig.configVersion}
    '';
  in with pkgs; [
    (workaround carlito)
  ];
}
```

Could we apply this `workaround` to all the packages in `fonts.fontconfig.confPackages` automatically, or am I missing something important ?

/cc @ericsagnes @ttuegel @vcunat

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.09.git.53fb6baa88 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46323
