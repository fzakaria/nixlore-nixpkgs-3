From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Fri, 21 Apr 2017 21:46:24 +0000
Message-ID: <24964.c296312926@nixpkgs.nixlore.dev>
In-Reply-To: <24964@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#issuecomment-296312926
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of those work today with this configuration but you're right, I probably don't want the activation script in here. I'll take it out for now. The EC2 boot configuration thing is what actually runs in our EC2 VM tests and those still pass after this PR :)

> On Apr 21, 2017, at 14:19, Charles Strahan <notifications@github.com> wrote:
>
> @copumpkin Perhaps it's best to keep the activate part as it was, then. Also, I could be wrong, but I thought there was a use case in the context of AMIs that went something like this:
>
> Create an image with a particular configuration
> When it first boots, the activation script reads some info from the environment, and possibly pulls down a new configuration.nix, which it then switches to
> That's essentially what one of your old PRs did (which I think I contributed a bit to, IIRC), right? My memory is a little foggy here.
>
> I would think calling activate would make it difficult (or impossible) to do such first-boot setup.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
