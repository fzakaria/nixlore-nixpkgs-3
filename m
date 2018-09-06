From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran wrapper adds a number of unused arguments on Darwin
Date: Thu, 06 Sep 2018 06:05:15 +0000
Message-ID: <46044.c418975253@nixpkgs.nixlore.dev>
In-Reply-To: <46044@nixpkgs.nixlore.dev>
References: <46044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46044#issuecomment-418975253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think auto-passing such an option is slightly risky over the long term, as it may hide other errors, e.g. user typos.  (No strong opinion.)  I wonder if using gfortran with clang is actually a "supported" combination upstream; I guess `gccStdenv` might be better, as you write.
