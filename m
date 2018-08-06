From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Mon, 06 Aug 2018 18:24:57 +0000
Message-ID: <23590.c410805012@nixpkgs.nixlore.dev>
In-Reply-To: <23590@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#issuecomment-410805012
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idea of storing the support level of a branch in a file named `.version-state.nix` inside the repository is wrong, because it associates a specific support level with each Git revision rather than with the branch. Thus, for example, if you build NixOS from a pinned revision that has `state = "supported"`, it will forever continue to show as "supported" even when the associated branch has long since become unsupported. Similarly, if you don't run `nixos-rebuild --upgrade`, the displayed support state of your system won't be updated.

Thus, since the set of supported branches is dynamic, this information should be fetched *at runtime*, e.g. in `nixos-rebuild` or from some systemd timer. We could have a file `https://nixos.org/channels/channel-info.json` that contains data like
```
{
  "nixos-17.09": { "supported": false, ... }
  "nixos-18.03": { "supported": true, ... }
}
```
which tools like `nixos-rebuild` can check against to see if the current branch is still supported.

As an aside, `nixosState` is a confusing name since it makes me think of the mutable state of the system (as in `system.stateVersion`).
