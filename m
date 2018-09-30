From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csa: init at 0.5.100810
Date: Sun, 30 Sep 2018 06:59:05 +0000
Message-ID: <47506.rc221449543@nixpkgs.nixlore.dev>
In-Reply-To: <47506.patch.396320cab710@nixpkgs.nixlore.dev>
References: <47506@nixpkgs.nixlore.dev> <47506.patch.396320cab710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47506#discussion_r221449543
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csa/default.nix b/pkgs/applications/audio/csa/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # after running either cellular leveler mono or stereo, the other stops working,
> +  # so we remove one of them:
> +  postInstall = "rm $out/lib/ladspa/celllm_3890.*";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://sourceforge.net/projects/csa/;
> +    description = "A group of LADSPA Audio plugins for FM broadcast and more.";

Could you remove the dot at the end of the description?
