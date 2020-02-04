From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Tue, 04 Feb 2020 21:19:41 +0000
Message-ID: <66528.c582120234@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-582120234
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case, we need to finish tarballs.nixos.org ASAP (it would've been better weeks ago or earlier, but here we are). I originally thought that bootstraps generated from 19.09 should be enough – that's what I tested above and they still seem to work fine (re-checked x86_64 now; EDIT: also aarch64 and i686, after a while).

:+1: - I talked with a few people at FOSDEM how we could improve the situation with bootstrap files (e.g. by using stuff from a binary cache by default), but this is something we should take care of after the branchoff.

> Still, I can't see a real reason to avoid generating them from recent unstable channel

Same here - I actually built the aarch64 bootstrap stuff with a gcc8 since the gcc9 changes weren't on master back then, so this should be fine :)

> By looking at the commits, we probably "can't" avoid changing all hashes from what's been currently built in the experimental Hydra jobset. (Though if someone told me the commits they were generated from and no build impurity changed the hashes from what's in cache.nixos.org already...)

Unfortunately I'm not sure anymore - I only built the aarch64 stuff as it was broken with glibc before :/

> Any thoughts about this?
After that, I'll try "forcing" someone to upload what we've agreed on.

Overall :+1:
