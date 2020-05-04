From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fonts.fontconfig.defaultFonts.emoji` does not work for some fonts
Date: Mon, 04 May 2020 03:09:43 +0000
Message-ID: <86713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86713
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`fonts.fontconfig.defaultFonts.emoji` does not change the `emoji` font, whether or not `fonts.fontconfig.penultimate.enable = true` is set.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `fonts.fontconfig.defaultFonts.emoji = [ "DejaVu Sans Mono" ]`
2. Run `fc-match emoji` to check font

**Expected behavior**
`fc-match emoji` should output `"DejaVu Sans Mono"`.

**Additional context**
The font set with `fonts.fontconfig.defaultFonts.emoji` appears as the second to top font in `fc-match -s emoji`. If you add a ~/.fonts.conf with
```
<?xml version='1.0'?>
<!DOCTYPE fontconfig SYSTEM 'fonts.dtd'>
<fontconfig>
  <alias binding="strong">
    <family>emoji</family>
    <prefer>
      <family>DejaVu Sans Mono</family>
    </prefer>
  </alias>
</fontconfig>
```
the given font is still second from top in `fc-match -s emoji`.

With `fonts.fontconfig.penultimate.enable = true`, it looks like a different issue, with a similar result. With `fonts.fontconfig.penultimate.enable = true`, changing `fonts.fontconfig.defaultFonts.emoji` has no effect on `fc-match -s emoji`. It looks like [`emoji` font is not set in fontconfig-penultimate.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/fonts/fontconfig-penultimate.nix#L155). With `fonts.fontconfig.penultimate.enable = true`, the above ~/.fonts.conf file **does** change the emoji font.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: fonts.fontconfig
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86713
