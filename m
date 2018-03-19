From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 22:37:18 +0000
Message-ID: <37369.c374407833@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374407833
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel @dezgeg @oxij  Thanks for the review!

@oxij

> Ah, you're right. That's unfortunate. libcapsule seems to be half-finished and abandoned and I'm not particularly exited about the idea of finishing the work myself. It's not my itch.

Nah, I didn't even consider you would implement it ^^" Just mentioned this to you since it was discussed before.

> And I'd prefer non-NixOS users to simply use drivers built by nix anyway. I.e. the only non-pure thing nix-built binaries would use on non-NixOS would be the kernel.

As @dezgeg said, unfortunately this is a problem for non-free drivers.

> As to this PR, everything except ad1d918 LGTM (but I have not run it yet). We ship `nvidiaLegacy*` and old AMD drivers in nixpkgs (and I use them on some of my machines), hence those should be fixed before merging the patch, I think.

`nvidia` (except really old ones) should be built by the generic builder nowadays so if it works with the latest driver it should work at least up to these. But as you noticed I haven't tried this on except latest nvidia drivers so yeah, this might need further fixing for AMD/very old nvidia. It's too hacky as is though, better to fix this in the drivers.

> - that assumes a distro that already does `libglvnd`, - doesn't solve the libcapsule problem. To be honest, I would remove all FHS/non-NixOS hacks from this PR so that people would not start to depend on this not-entirely-correct-not-always-working behavior and do everything `nixGL`-style.

Hm, I usually prefer things in order "don't work at all" < "work sometimes but you'll need a documented fix for others" < "don't work at all with clear instructions _when attempted_ what do you need to do" < "just work" so it seems better to me than current state (I don't think we can make binaries output a warning prompting for `nixGL`).
