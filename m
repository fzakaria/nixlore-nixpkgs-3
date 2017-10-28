From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wxwidgets: fix assertion using hide in destroy
Date: Sat, 28 Oct 2017 21:46:45 +0000
Message-ID: <30909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30909
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I have been experiencing errors while using FileZilla due to the bug in wxwidgets library.
Annoying pop up with error message is appearing every time FileZilla is started.

>
>  wxTopLevelWindowBase::Destroy calls Hide on itself if there is at least one other top level window.
> Unfortunately calling Hide on a window that has not yet been created causes an assertion on wxGTK.
> It is very easy to reproduce with this snippet you could for example add to the minimal sample in
>
> MyFrame::OnAbout:
> (new wxDialog)->Destroy();
>
> Both WX_3_0_BRANCH and master are affected by this issue.
>
>

The error messages is here: https://gist.github.com/anonymous/38f27cbdc43c96a9c7fe063c3a10a08c

The bug is tracked here: https://trac.wxwidgets.org/ticket/17942

Patch source available here: https://trac.wxwidgets.org/attachment/ticket/17942/fix_assertion_using_hide_in_destroy.diff

>
> I have attached a patch for this issue. With it, Hide is only called if the window is actually shown.
>
> The attached patch has been created against WX_3_0_BRANCH but also applies cleanly against master.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [+] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [+] Tested execution of all binary files (usually in `./result/bin/`)
- [+] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30909
base-commit: ed8e485c5dd4af5cbf99938fd6d9c8ebf8f76049
