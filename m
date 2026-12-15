From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 03:58:02 +0000
Message-ID: <599530.c7722870930@nixpkgs.nixlore.dev>
In-Reply-To: <599530@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#issuecomment-7722870930
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also feel it is going to delve into the diminishing returns quite quickly
> 
> Somewhat. Some numbers:
> flags 	grouped 	--sort=name
> no --long 	38.30 MB 	40.73 MB
> --long=23 (8 MiB) 	38.31 MB 	40.66 MB
> --long=24 (16 MiB) 	37.95 MB 	39.80 MB
> --long=25 (32 MiB) 	37.60 MB 	39.12 MB
> --long=26 (64 MiB) 	37.46 MB 	38.51 MB
> --long=27 (128 MiB) 	37.37 MB 	38.18 MB
> 
> I'll revert the `--long=27` change since it can go into a follow-up commit to help this PR along. But we are leaving some space savings on the table.

Do note my comment isn't really a blocker.
 
> > only netted like ~3 MiB in a ~40 MiB file
> 
> I think 8% size reduction is high, no? Though the 5% reduction without `--long=` is also really good too.

I guess yeah, although I feel it's a bit sketchy to tune the decompressing side to it's flagless limits, perhaps if/when our repo grows bigger? (read, in a few years, likely) (although I'm not entirely sure)
