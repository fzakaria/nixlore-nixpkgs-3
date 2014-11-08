From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sat, 08 Nov 2014 18:27:57 +0000
Message-ID: <4678.c62269882@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-62269882
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I think that's the best approach. I'm somewhat glad it was merged
though, since it resulted in issues caught being on time ;)

Eventually, a unit test for unetbootin would be ideal. It's really hard to
predict whether changes against syslinux and its configuration will keep
working. Also, it'll be hard to predict whether changes in unetbootin
affects this ISO. Would be best to catch that asap.

Also, I saw that unetbootin added support for archlinux by recognizing the
bootlabel in its ISO. If all fails to solve it from our side, we can still
discuss with the dev of unetbootin for cooperation (might be a good idea
anyway).

On Sat, Nov 8, 2014, 14:36 lethalman notifications@github.com wrote:

> Reverting for now, we can reintegrate at a later time. Thanks a lot for
> your hard work @bobvanderlinden https://github.com/bobvanderlinden . We
> can keep making this better [image: :+1:]
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-62257882.
