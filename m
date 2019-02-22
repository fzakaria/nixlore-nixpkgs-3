From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools broken
Date: Fri, 22 Feb 2019 17:53:01 +0000
Message-ID: <56209.c466485813@nixpkgs.nixlore.dev>
In-Reply-To: <56209@nixpkgs.nixlore.dev>
References: <56209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56209#issuecomment-466485813
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this relates to a caching optimization I did.

>
> persistent_volume=$(docker volume create myvol) &&
> docker <snip> -v ${persistent_volume}:/nix <more args>

Why wouldn't this work? The general idea is that everything that is ever downloaded ends up in the Nix store on a persistent volume on the host. Disabling this optimization results in a working system.

For a single version of nixpkgs this optimization worked as planned, but when I updated the treeish to a newer version it instantly broke. That is, the persistent volume does something different than being a plain cache and Nix is sensitive to other files already being present, which suggests some kind of impurity.
