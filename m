From: "mboisson" <mboisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Fri, 03 Feb 2017 17:19:19 +0000
Message-ID: <18995.c277307115@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-277307115
X-GitHub-Login: mboisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue when compiling older versions of GCC. 

gcc 4.8 compiles fine, but at run time, it tries to use stack-protector-strong, which is not supported. 

I've wasted about 8 hours so far trying to fix this broken thing.... 
[mboisson@build-node easybuild-easyconfigs]$ gcc --version
gcc: erreur: unrecognized command line option ‘-fstack-protector-strong’
gcc (GCC) 4.8.5


Our fork of nixpkgs is based on 16.09 and is here: 
github.com/computecanada/nixpkgs

is there any commit I could pull to fix this ?
