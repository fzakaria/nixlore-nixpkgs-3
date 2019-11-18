From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia-extractor: init at 2.1_beta2
Date: Mon, 18 Nov 2019 04:08:57 +0000
Message-ID: <73589.rc347195096@nixpkgs.nixlore.dev>
In-Reply-To: <73589.patch.e7fea062cebf@nixpkgs.nixlore.dev>
References: <73589@nixpkgs.nixlore.dev> <73589.patch.e7fea062cebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73589#discussion_r347195096
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/essentia-extractor/default.nix b/pkgs/tools/audio/essentia-extractor/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -p $out/bin
> +    cp streaming_extractor_music $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://acousticbrainz.org/download";
> +    description = "AcousticBrainz audio feature extractor";
> +    license = licenses.gpl3Plus;

Is this the right license? I see AGPL on the top-level repo at https://github.com/MTG/essentia
