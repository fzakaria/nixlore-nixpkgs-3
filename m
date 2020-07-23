From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchCargoTarball: backport to 20.03
Date: Thu, 23 Jul 2020 11:33:38 +0000
Message-ID: <79981.c662956256@nixpkgs.nixlore.dev>
In-Reply-To: <79981@nixpkgs.nixlore.dev>
References: <79981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79981#issuecomment-662956256
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. That's effectively what I already did. Just took a little while to
track down this cause.

On Wed, Jul 22, 2020, 11:00 PM Benjamin Hipple <notifications@github.com>
wrote:

> With 20.09 not that far away I'd say no. This is a no-op functionally to
> the end-user, but it's a rebuild-the-rust-world and a ton of sha changes in
> the release branch, as well as an API change mid-stable release for those
> consuming the nix exprs directly.
>
> I'd do something like this as a work around:
>
> cargoSha256 = if <condition> then X else Y;
>
> where <condition> is something like switching on system.stateVersion ==
> 20.03.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/79981#issuecomment-662795839>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYIY3F2S3GGQP4EFTHPDR46RTZANCNFSM4KUJ3E3A>
> .
>
