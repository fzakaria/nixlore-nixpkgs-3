From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygmentex: add tlType attribute; install latex style and demo
Date: Wed, 20 Feb 2019 11:44:29 +0000
Message-ID: <56063.c465541287@nixpkgs.nixlore.dev>
In-Reply-To: <56063@nixpkgs.nixlore.dev>
References: <56063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56063#issuecomment-465541287
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem to work for me. I'm trying to do
> 
> ```shell
> nix-shell -I nixpkgs=`pwd`/nixpkgs --pure \
>   -p 'texlive.combine { pygmentex = { pkgs = [pygmentex]; }; inherit (texlive) scheme-basic; }' \
>   -p which \
>   --run "which pygmentex; which pygmentex.py"
> ```

It works for me when I add `-p pygmentex` to that command line.

In other words the script is not being put  into the `bin` dir of the texlive combined output, but it is put into `share/texmf/bin`, which seems not be searched for executable files.

The style file `pygmentex.sty` is ok.

That is bad because I have to mention `pygmentex` twice.
