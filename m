From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Fri, 18 Dec 2026 09:57:18 +0000
Message-ID: <554077.rc4975803193@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4975803193
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218095718.PKtIJIW23KTwFlJC4gYuVvhZRV1CuXQoojYsCbXJovQ@z>

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  env.CGO_ENABLED = 1;
> +
> +  ldflags = [ "-X github.com/jim-ww/kage/version.Version=${finalAttrs.version}" ];
> +
> +  doCheck = false;
> +
> +  buildInputs = [ alsa-lib ];

Here too. Maybe in the future more libraries will appear here.
