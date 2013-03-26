From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Tue, 26 Mar 2013 11:45:40 +0000
Message-ID: <386.c15453546@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15453546
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Mar 26, 2013 at 03:54:58AM -0700, Peter Simons wrote:

> I just created a fresh virtual machine running Ubuntu 12.04, installed Nix 1.5.1 from the nixos.org website, and ran `nix-env -i tig`. That worked just fine:
> 
> ```
> installing `tig-1.1'
> these derivations will be built:
>   /nix/store/4hh3935anmmhl13q8lmdkgdsxzh46gq6-tig-1.1.drv
>   /nix/store/9brfbp9gk7x3qim52q49rckhw7vw08h2-asciidoc-8.6.8.drv
>   /nix/store/ckn6dnnb0ayjbdn3avpqvqa5rs35k2w1-tig-1.1.tar.gz.drv
>   /nix/store/j9bgfp4q6h8gdi4b6idvi1r39b5hagvz-asciidoc-8.6.8.tar.gz.drv
> these paths will be fetched (13.16 MiB download, 73.57 MiB unpacked):
>   /nix/store/bh469szgh5glm0d34wy4sjf2ja9qvqni-getopt-1.1.4
>   /nix/store/grym7s2l2ylfjq96vi8rffgy65kfpjqi-docbook-xsl-1.72.0
>   /nix/store/j1zbjxf4wfk5dxmrk2lg5n38gmb03sdm-libxml2-2.9.0
>   /nix/store/ml128hlikbl14q4cwviafpaskskx1a3f-ncurses-5.9
>   /nix/store/xnf8ywwzax4b0jl55p70h5nvzi4jgrpc-libxslt-1.1.27
>   /nix/store/yzj6p5f7iyh247pwxrg97y3klm6d0cni-python-2.7.3
>   /nix/store/zn5m149kxfpg3syvx5j8s265ywpxqzfa-xmlto-0.0.23
> ```
> 
>    [... build omitted ...]
>    /nix/store/6rilsz5pmwkq0iny4nsxlr94g8m1y0n2-tig-1.1/bin/tig
>    patching script interpreter paths
>    building path(s) `/nix/store/5rb123whcs9qld3g0fdzfi7hvvckc8h2-user-environment'
>    created 48 symlinks in user environment
> 
> @frozenQueue, it would probably be best if you started over with a fresh install and check whether the problems persist. I see that you use Nix 1.3? Maybe it's worth trying what happens with the current version.

Peter, you are using /nix/store. The broken point is not using /nix/store (requiring
stdenv rebuild), and not being root (can't chroot for nix not to find /usr).
