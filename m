From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: generate and install zsh completion
Date: Mon, 18 Mar 2019 06:11:23 +0000
Message-ID: <57842.c473782461@nixpkgs.nixlore.dev>
In-Reply-To: <57842@nixpkgs.nixlore.dev>
References: <57842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57842#issuecomment-473782461
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Ha, well this is because I forgot to upstream porting `lab` over to
the new `buildGoModule` goodness.
Which apparently has different behavior re:outputs?
Doesn't matter here, but that's why $out worked for me :3.

Will address in a few.

On Sun, 17 Mar 2019 21:22:52 -0700, worldofpeace <notifications@github.com> wrote:
> worldofpeace commented on this pull request.
>
>
>
> > @@ -17,6 +17,12 @@ buildGoPackage rec {
>
>    goDeps = ./deps.nix;
>
> +  postInstall = ''
> +    mkdir -p $out/share/zsh/site-functions
> +    LAB_CORE_HOST=a LAB_CORE_USER=b LAB_CORE_TOKEN=c \
> +    $out/bin/lab completion zsh > $out/share/zsh/site-functions/_lab
>
> ```suggestion
>     $bin/bin/lab completion zsh > $bin/share/zsh/site-functions/_lab
> ```
>
>
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/57842#pullrequestreview-215413102Non-text part: text/html
