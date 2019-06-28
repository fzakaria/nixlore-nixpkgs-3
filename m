From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Fri, 28 Jun 2019 18:21:32 +0000
Message-ID: <45105.c506832026@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-506832026
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in getting this further. What is the current status? From what I understand it needs to be rebased and there is a problem with the initrd build.

Libraries that may need to be overridden (e.g. `libGL` for drivers that don't support libglvnd) can still be linked the old way (normal soname and directory in RUNPATH). I also think that the same should be done for `libc` because having more than one instance of libc loaded supposedly is not supported and does not work.
