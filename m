From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Wed, 10 Feb 2016 14:11:13 +0000
Message-ID: <12203.c182391347@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-182391347
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra how do you know write performance is the key factor here? I think
@ttuegel thought that too until he ran some tests and found that read
performance was a major factor
On Wed, Feb 10, 2016 at 09:09 Eelco Dolstra notifications@github.com
wrote:

> @domenkozar https://github.com/domenkozar The problem is not reading
> the Nix expressions, it's writing the .drv files to disk. (There is also
> some slowness on the PostgreSQL side, but that's probably not too bad.)
> 
> Plot of nixpkgs:trunk evaluation time:
> 
> [image: nixpkgs-trunk-eval-time]
> https://cloud.githubusercontent.com/assets/1148549/12949237/1595eeb6-d007-11e5-8d77-ea89eafcdd92.png
> 
> By comparison, this takes only 230s on my home computer (with SSD).
> 
> Number of jobs in the nixpkgs:trunk jobset:
> 
> [image: nixpkgs-trunk-size]
> https://cloud.githubusercontent.com/assets/1148549/12948838/e568e754-d004-11e5-8cdd-bbd824d37108.png
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-182390701.
