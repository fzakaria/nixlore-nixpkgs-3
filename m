From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miso: init at 0.2.0.0
Date: Wed, 12 Jul 2017 15:49:43 +0000
Message-ID: <27322.c314812595@nixpkgs.nixlore.dev>
In-Reply-To: <27322@nixpkgs.nixlore.dev>
References: <27322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27322#issuecomment-314812595
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that is a much better idea. Yes overriding source is overkill. Will fix soon. Overriding is necessary because the derivation on hackage-packages.nix was not created with '--compiler ghcjs'.

Sent from my iPhone

> On Jul 12, 2017, at 8:23 AM, Peter Simons <notifications@github.com> wrote:
>
> @peti requested changes on this pull request.
>
> IMHO, it would be much better to augment the existing expression of miso with the missing settings, i.e. via overrideCabal. Replace the whole expression feels like overkill, particularly the override of the src field, which means that this expression effectively prevents any version updates on Hackage from making it into the package set.
>
> Also, please add a comment to the code that explains why this override is necessary in the first place.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
