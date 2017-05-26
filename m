From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lilypond-with-fonts: fix quoting
Date: Fri, 26 May 2017 09:58:27 +0000
Message-ID: <26118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26118
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It looks like the wrapper script changed its quoting at some point, which broke `lilypond-with-fonts`. This commit fixes it. I'd love to have tests for this going forward, but I'm not sure how best to approach writing them. Manually, I can check as follows.

Assuming:
```nix
{
  my-lilypond = lilypond-with-fonts.override {
    fonts = with openlilylib-fonts; [ improviso ];
  };
}
```

The output of:
```fish
 lilypond -dshow-available-fonts
```
... should include several lines that start with:
> family improviso


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26118
base-commit: e284740dd5265a8f30699692aa1bb59df5dfb9d6
