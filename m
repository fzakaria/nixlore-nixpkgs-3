From: "akirakyle" <akirakyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Fri, 24 Apr 2020 05:51:14 +0000
Message-ID: <83049.c618815537@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-618815537
X-GitHub-Login: akirakyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to reopen this issue but it seems that neither #82886 for 20.03 nor #83249 for master fundamentally changed anything. It looks like the `tested` jobset still doesn't get any aarch64  constituents beyond `iso_minimal` `sd_image` for the `nixos:trunk-combined` or `nixos:release-20.03` jobsets which I understand to be what the `nixos-unstable` and `nixos-release-20.03` channels track. It appears that those PRs  only fixed the nixos:release-20.03-aarch64 jobset by removing x86_64 constituents. @vcunat brought up this issue in [#83249](https://github.com/NixOS/nixpkgs/pull/83249#issuecomment-605408317)

> I believe we need some overall thought on the design we have around the jobsets and channels with regards to platforms. Currently we seem to be stuck half-way between separated and integrated aarch64.
> 
> For instance, if I were aarch64 user, I wouldn't really know what channel/commit to follow. The channel-advancing jobsets like [trunk-combined](https://hydra.nixos.org/jobset/nixos/trunk-combined) only contain aarch64 tests but no packages, so channels might advance before most binaries are there. There are separate jobsets to get most aarch64 binaries (e.g. [release-20.03-aarch64](https://hydra.nixos.org/jobset/nixos/release-20.03-aarch64)...), but I see no convenient way to "follow" these without a channel/branch.

In looking at nixos/release-combined.nix and the hydra configuration tab for the various nixos jobsets built by calling that nix expression I see that in fact the changes implemented by #82886 and #83249 would have an effect if `supportedSystems` was set on hydra to include aach64 for either [trunk-combined](https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-configuration) or [release-20.03](https://hydra.nixos.org/jobset/nixos/release-20.03#tabs-configuration) or both. This would make the normal channel update process for users on aarch64 consistent with that on x86-64 however it would potentially slow channel updates for x86-64 updates when aarch64 tested constituents fail (also then release-20.03 would strictly contain release-20.03-aarch64?).

As I've learned more about this, I think I've become convinced that it would be best to have a separate channel tracking release-20.03-aarch64 that then users could have their system track. Right now an aarch64 user that does a channel update could potentially encounter a case where something as basic as ssh breaks since the x86-64 tests might pass and the channel advances while the aarch64 tests fail. However an x86-64 user shouldn't have to wait for a critical security update on account of an aarch64 test failing.

Perhaps trunk-combined could set `supportedSystems = [ "x86_64-linux"  "aarch64-linux"]` which might encourage faster fixing of issues on aarch64 as they occur and allow aarch64 users to follow the unstable channel more readily (this may also benefit the mobile-nixos project, see for example NixOs/mobile-nixos#93).
