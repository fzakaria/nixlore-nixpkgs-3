From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deer: init at 1.4
Date: Thu, 31 Aug 2017 02:58:43 +0000
Message-ID: <28779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28779
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote the patch. Unfortunately it's Nix specific because upstream
rejected it because Ubuntu Trusty's version of realpath doesn't seem to
have the `--relative-to` option. (Upstream used to use realpath before).
But for Nix, our version of realpath is recent enough. Also, upstream
will probably use realpath again anyway in May 2019 when Ubuntu Trusty
becomes unsupported, so this patch should probably be used.

###### Motivation for this change

I want to use this

- https://github.com/Vifon/deer

I thought about putting it under `pkgs/applications/misc` because that's where ranger is, and this is inspired by ranger, but this isn't really an 'application' like ranger is, it's a zsh function, so I decided to place it under `pkgs/shells/zsh-deer` instead.

I'm not sure how darwin would handle the use of `realpath` (I don't use it)? Will it just work, or should I be using `${coreutils}/bin/realpath` instead?

Also, for the prePatch phase, I tried to do the following instead because I thought it would read better, but it didn't work, it said unknown option to sed command s (meaning probably the slashes didn't get escaped properly):
``` nix
{
  prePatch = ''
    sed -i '157s/perl/'\
    ${builtins.replaceStrings ["/"] ["\\/"] "${perl}/bin/perl"}'/' \
    deer
  '';
}
```
But I don't know what I'm doing wrong? For example:
``` nix-repl
nix-repl> builtins.replaceStrings ["/"] ["\\/"] "/nix/store/hash/foo/bar"
"\\/nix\\/store\\/hash\\/foo\\/bar"

```
The output seems to be correct in that it displays a string which should eventually evaluate to a literal `\/nix\/store\/hash\/foo\/bar` value, so it should be properly escaped for sed, right?

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28779
base-commit: fb182034500aa71de27a86439f349f3654bae515
