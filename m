From: "kostix" <kostix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go does not build
Date: Fri, 25 Aug 2017 08:55:23 +0000
Message-ID: <27357.c324861943@nixpkgs.nixlore.dev>
In-Reply-To: <27357@nixpkgs.nixlore.dev>
References: <27357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27357#issuecomment-324861943
X-GitHub-Login: kostix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd note that on Debian, the `sysctl` command is under `/sbin`, and `/sbin` is — by default — not listed in the users' `$PATH`.

Unfortunately, there seems to be no agreed-upon location of this program. For instance, on a nearby Gentoo system I have access to, it's located under `/usr/sbin`, and this location might eventually be standardized by Debian as well due to the so-called [`/usr` merge](https://wiki.debian.org/UsrMerge).

Maybe the script could be taught to try several possible locations?
