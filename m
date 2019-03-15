From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musly: init at unstable-2017-04-26
Date: Fri, 15 Mar 2019 00:04:34 +0000
Message-ID: <57389.rc265810819@nixpkgs.nixlore.dev>
In-Reply-To: <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev> <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389#discussion_r265810819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musly/default.nix b/pkgs/applications/audio/musly/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dominikschnitzer";
> +    repo = "musly";
> +    rev = "f911eacbbe0b39ebe87cb37d0caef09632fa40d6";
> +    sha256 = "1q42wvdwy2pac7bhfraqqj2czw7w2m33ms3ifjl8phm7d87i8825";
> +  };
> +  buildInputs = [ cmake eigen (libav_all.override { vaapiSupport = stdenv.isLinux; }).libav_11 ];
> +  preBuild = ''

This whole attribute is not necessary at all – adding `cmake` to build inputs will do that automatically.
