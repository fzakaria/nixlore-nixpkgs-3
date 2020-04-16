From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 16 Apr 2020 15:14:40 +0000
Message-ID: <84522.c614716056@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-614716056
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy keeping the config up-to-date with most recent security options is a boring chore and it's ideal to outsource it, but not using a third-party "hardened" patchset was a deliberate choice. I think it's a mistake to rely on something like this without serious backing. I'd rather have a fresh kernel that misses a config than a stale kernel. The linked issue (to the new upstream) does not inspire too much confidence in me, TBH. Anyway, I don't have the ability to maintain the hardened stuff as actively as I'd like so I'm happy to defer to your judgement & general consensus on these matters.

I don't think using the patch set would be worthwhile if it was just configuration default changes; it's the additional hardening features and patches, some ported from grsecurity/PaX, that add the real value. I just think it makes sense to stay in sync with the patch set's configuration if we're using it.

As far as backing goes, this patch set is at least used by multiple distros (Arch, CLIP OS), which I think gives it the most backing of any public kernel hardening parch set. I don't claim it necessarily has vibrant, incredibly active development, but I think applying a [relatively small number of patches](https://github.com/anthraxx/linux-hardened/compare/9fbe5c87eaa9b72db08425c52c373eb5f6537a0a...5.6.2.a) is worth the gains in hardening, and I'd expect the average user of the hardened profile to prefer it over the vanilla kernel.

> As a general comment: I believe that close-to-zero cost hardening should be moved to generic configs if at all possible instead of modifying the hardened profile to accommodate desktops/gaming/development. Anyway, I understand my perspective and priorities differ from many (most?) hardened profile users, so I guess it's only appropriate that someone else take a more active role in maintaining it.

I agree that most hardening should be in the default profile (and would like to move the Kconfig in that direction) and that it's okay for a more hardened kernel configuration to restrict compatibility somewhat, but with the following caveats:

* Being willing to pay a performance penalty for hardening is different from paying a major compatibility penalty. I'm okay with my desktop being slower at the expense of additional security, but not being able to run things altogether is a different trade-off. Machines where you run arbitrary untrusted code from the internet are the ones where the defence-in-depth kernel protection measures offered by a hardened kernel are the *most* important, not least.
* Nix builds are not a "development-only" activity. Everyone runs them on system configuration upgrades and many deploy pipelines involve active use of the Nix daemon; having Nix builds run unsandboxed is a meaningful increase in attack surface for pretty much any NixOS machine in practice.

People who want to do serious, server-specific hardening will probably want to tweak the kernel configuration to their exact use case, and will need to compile their own kernel for the best mitigations anyway because of RANDSTRUCT, so I think given the status quo where people would really rather not add more kernels to Hydra and we only have one binary hardened kernel variant, it makes sense to make some concessions to compatibility. (That said, I'm of the opinion that the changed defaults here do not even meaningfully increase kernel attack surface; `CLONE_NEWUSER` is only accessible to root, and the potential attack surface it exposes in the first place is "escalation to root", so I think privileged-only user namespaces are a low-risk feature.)

(For what it's worth, I don't feel great about the hardened kernel having 32-bit emulation enabled and wouldn't want to treat it as too much of a precedent!)
