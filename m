From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Resurrect Nix Darwin sandbox
Date: Thu, 07 Sep 2017 17:58:49 +0000
Message-ID: <29087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29087
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a combined Nix + Nixpkgs issue, because the relevant work spans both repositories. This used to work, but broke a while ago and nobody's had the time to fix it.

The end result of this work should be:

- [ ] Most of nixpkgs (definitely all major packages) should build with sandbox enabled on Darwin
- [ ] All Darwin Hydra builders have it enabled
- [ ] The mechanism is reasonably safe by default (i.e., packages can't just specify arbitrary sandbox profiles to break out)
- [ ] Nix defaults to `sandbox=true` on Darwin because the default Darwin channel builds fine on it

This is a fair amount of work but should hopefully be fairly mechanical.

@edolstra for testing progress on this issue, is there a way to create a single Hydra jobset that enables the sandbox? That would allow us to improve things without affecting mainline builds.

Some relevant PRs (I'll edit to add more as I put them up):

- https://github.com/NixOS/nix/pull/1616

cc @LnL7 @domenkozar @pikajude

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29087
