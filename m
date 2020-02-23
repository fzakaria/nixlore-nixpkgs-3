From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/acme: Must-Staple and extra flags
Date: Sun, 23 Feb 2020 16:43:53 +0000
Message-ID: <80900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80900
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Split out from #80856.

Responding to @m1cr0man from there:

> The first two look good to me! I probably need this on my own setup with the 28 certs I'm trying to validate there, to avoid rate limits stuck_out_tongue
>
> As for the additionalLegoRenewFlags, I actually had something similar (`extraFlags`) before I made the PR for lego (#77578, actually it was [here](https://github.com/redbrick/nix-configs/blob/67a927d9bc3cf0507e8c06f637dbbb0b4a6d676f/services/certs/rbacme.nix#L120)) . I removed it because I felt it was too solution specific, and if we were to change acme clients again, this flag would have to be deprecated. With the other options like mustStaple and dnsPropagationCheck, at least if the next client has those features we can rewrite the arguments, but if people have random extra arguments then we can only break their configuration.
>
> I am not against the idea either, for power users there is certainly desire to allow for custom flags to the service, but they run the above risk of it breaking some day. Would love to hear some other opinions on the matter. :slightly_smiling_face:

I personally think that it's better for `additionalLegoRenewFlags = ["--my-option"]` to break cleanly at a later date than it is for people to be unable to use the NixOS module if they need additional configuration, but I realize that this is a somewhat philosophical difference. I made sure to include the name of the command in the configuration option so that there's no clash with a possible later `additionalCertbotFlags` or similar.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80900
base-commit: f727955f3bad45f77438ae6833545f0c7ae5aff1
