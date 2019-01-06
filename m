From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Sun, 06 Jan 2019 22:38:24 +0000
Message-ID: <53515.c451781768@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-451781768
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The layer list is sorted already in the same way. The load may not be cached but when pushing, minimal layers will be pushed. Same with fetching. At least, that has been my experience.

Graham

> On Jan 6, 2019, at 14:42, Teo Klestrup Röijezon <notifications@github.com> wrote:
>
> Ultimately this is a Docker/storage driver issue (the lower file should be tracked externally instead), but we should be able to minimize the impact by sorting the layer list according to the same popularity contest algorithm that is currently used to decide which derivations deserve to become separate layers.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
