From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Make GCC 5.x the default
Date: Mon, 31 Aug 2015 17:10:47 +0000
Message-ID: <8729.c136431161@nixpkgs.nixlore.dev>
In-Reply-To: <8729@nixpkgs.nixlore.dev>
References: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136431161
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no reason to disable this in nix given that they promise old binaries
will still work, and new source compiles will use the new implementation of
functions which conform go the c++11 spec. As far as I know the changes do
not affect visible behavior so much as expected underlying behavior.
Therefore the only thing we actually lose is the ability for our binaries
to use an old libstdc++, which shouldn't be a problem in nix.

On Mon, Aug 31, 2015, 09:30 Eelco Dolstra notifications@github.com wrote:

> See https://gcc.gnu.org/onlinedocs/libstdc++/manual/using_dual_abi.html.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136421679.
