From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Fri, 26 Oct 2018 18:44:01 +0000
Message-ID: <49080.rc228629639@nixpkgs.nixlore.dev>
In-Reply-To: <49080.patch.6ba1fcf9701d@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev> <49080.patch.6ba1fcf9701d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#discussion_r228629639
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hybridreverb2/default.nix b/pkgs/applications/audio/hybridreverb2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "15mba9qvlis0qrklr50wp3jdysvmk33m7pvclp0k1is9pirj97cb";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ cmake lv2 alsaLib libjack2 freetype libX11 gtk3 pcre

cmake is probably a nativeBuildInput
