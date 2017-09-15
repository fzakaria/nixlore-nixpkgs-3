From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `mutt` causes `texlive-bin`, `systemd` (and others) to be build
Date: Fri, 15 Sep 2017 08:42:26 +0000
Message-ID: <29368.c329720122@nixpkgs.nixlore.dev>
In-Reply-To: <29368@nixpkgs.nixlore.dev>
References: <29368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29368#issuecomment-329720122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 1b1fc65, mutt and all deps are in the binary cache.

If you did some changes, like in ncurses, lots of things get rebuilt.  TeX is used for generating docs in some packages, for example.  Ncurses is also used very deep in the stacks, e.g. in python or readline.
