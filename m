From: "lcisn" <lcisn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.11.0 -> 2.11.2
Date: Wed, 07 Dec 2016 10:53:45 +0000
Message-ID: <20026.c265417162@nixpkgs.nixlore.dev>
In-Reply-To: <20026@nixpkgs.nixlore.dev>
References: <20026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20026#issuecomment-265417162
X-GitHub-Login: lcisn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure texlive should be a dependency... TexStudio as an editor works very well without it, and many people edit their .tex file without compiling them for some time. In the same vein should we add dependencies for a pdf/ps/dvi viewer, asymptote, metapost and so on since TexStudio can also use them ?

Plus some people just want latex, others want pdflatex or lualatex or xelatex. Even if you have texlive, you won't have all the latex packages for every user (and you shouldn't since this represent an enormous amount of stuff, very unexpected simply to install an editor). Some will want to pick only what they use, others will try to download everything latex in the world.

It is also unlikely that someone will try to install TexStudio thinking it is an independent piece of software. All those who come to use TexStudio are firstly LateX users, their editor of choice is only secondary to this. Most will have started by installing texlive (their selection of it) and will only later pick TexStudio or TexMaker as an editor for .tex files. No one will be surprised by installing TexStudio that it won't work without latex and would not know how to find it.
