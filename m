From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: init
Date: Thu, 05 Apr 2018 22:10:43 +0000
Message-ID: <38489.rc179614945@nixpkgs.nixlore.dev>
In-Reply-To: <38489.patch.add9f5cf4a7a@nixpkgs.nixlore.dev>
References: <38489@nixpkgs.nixlore.dev> <38489.patch.add9f5cf4a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38489#discussion_r179614945
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "1dmdhyz27bh74qmvncfd3kw7zqwnd05bhxcfjjav98z5qrxdygj4";
> +  };
> +
> +  preConfigurePhases = "autoconfPhase";
> +
> +  autoconfPhase = "./autogen.sh";
> +
> +  buildInputs = [ autoconf automake pkgconfig gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav libupnp makeWrapper ];

Could you move the programs required to build (`autoconf`, `automake`, `pkgconfig`, `makeWrapper`) to `nativeBuildInputs`
