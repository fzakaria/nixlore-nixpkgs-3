From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular warns about missing breeze icon theme
Date: Thu, 10 Jan 2019 12:28:32 +0000
Message-ID: <53750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53750
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting `okular`, it gives warnings that an icon theme is not installed:

```sh
$ okular /path/to/my.pdf
Icon theme "breeze" not found.
Icon theme "breeze" not found.
Error: standard icon theme "breeze" not found!
Icon theme "breeze" not found.
Icon theme "breeze" not found.
Error: standard icon theme "breeze" not found!
```

What's going on here?  Do I have to manually install the breeze icon theme?  Would this be the `breeze-icons` package?

As an end-user, it would be nice if the `okular` derivation just pulled in an icon theme that would be used if I don't already have one installed.  If it is known that `okular` gives warnings without an icon theme, it would be nice if it just worked correctly when installed.

### Steps to reproduce

I've installed `okular` with `nix-env` in 18.09.

In my `/etc/nixos/configuration.nix`, I've enabled the X server, but I don't have any desktop environment enabled:

```nix
{
   services.xserver.enable = true;
}
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1822.0a8f35c998f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1822.0a8f35c998f"`
 - channels(illabout): `"unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53750
