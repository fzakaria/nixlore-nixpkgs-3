From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Sat, 07 Nov 2015 16:46:48 +0000
Message-ID: <10834.c154722607@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154722607
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, we found it!
> It's the Makefile of OpenBLAS that supposes the command which exists, when it calls which gfortran. But on OSX (contrary to Linux) which is not transitively in the dependencies.

I cannot find any reference to `which` in the Makefile. Could you show me where this is the case? The package should be patched to use the absolute path to `gfortran` anyway, instead of calling `which`.
