From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.1
Date: Sat, 14 Nov 2026 18:13:55 +0000
Message-ID: <550225.rc4575024461@nixpkgs.nixlore.dev>
In-Reply-To: <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev> <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#discussion_r4575024461
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114181355.lA__gT9gmxylNbu5vKASu-xnDexxda2duuj1we4EvwA@z>

> diff --git a/pkgs/by-name/hb/hbkit/package.nix b/pkgs/by-name/hb/hbkit/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  # without it the tests that extract from synthetic archives skip themselves
> +  preCheck = ''
> +    export HBK_LZ4="${liblz4}"
> +  '';
> +
> +  pythonImportsCheck = [ "hbkit" ];
> +

Also add  a versionCheckHook
