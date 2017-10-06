From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: init at 0.1.7
Date: Fri, 06 Oct 2017 14:04:52 +0000
Message-ID: <30105.rc143198179@nixpkgs.nixlore.dev>
In-Reply-To: <30105.rc142867413@nixpkgs.nixlore.dev>
References: <30105@nixpkgs.nixlore.dev> <30105.rc142867413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30105#discussion_r143198179
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  checkPhase = "ctest";
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(

Good call, thanks! Updated to remove the redundant bits.
