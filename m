From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package MirageOS
Date: Tue, 30 Mar 2021 17:07:23 +0000
Message-ID: <23955.c810429267@nixpkgs.nixlore.dev>
In-Reply-To: <23955@nixpkgs.nixlore.dev>
References: <23955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23955#issuecomment-810429267
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an update: With a preliminary setup for this I've managed to build the `stub_resolver` unikernel for the xen target as well (although I couldn't test it because I have nowhere to set up a Xen hypervisor unfortunately). The interesting commits for this are the following (on a temp branch of mine):

*  <https://github.com/sternenseemann/nixpkgs/commit/6238ee157476824c821651b3e33c002ef4c7d405>
* <https://github.com/sternenseemann/nixpkgs/commit/d8a3832ac4f656fd00e812a6b4bb183e745c712e>

Having a Unikernel which supports multiple targets is relatively ugly and annoying to set up currently (since, as pointed out before, the dependency resolution is quite complex). With the current state of MirageOS this could probably be made nicer for nix by using import from derivation or code generation (for nixpkgs).

However, MirageOS 4 and its migration to dune promises to make things simpler for us as well (stuff like [virtual libraries](https://dune.readthedocs.io/en/stable/variants.html) could be used to handle the different backends for targets for example). Additionally the build system for solo5 and mirage / ocaml-freestanding will likely change in the future (most likely for the better). Therefore I'll probably not do too much further on this until MirageOS 4 is released.
