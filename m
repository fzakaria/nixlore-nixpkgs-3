From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 3.1.1 -> 4.6.3
Date: Tue, 24 Nov 2026 16:31:34 +0000
Message-ID: <592630.rc4683205253@nixpkgs.nixlore.dev>
In-Reply-To: <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
References: <592630@nixpkgs.nixlore.dev> <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592630#discussion_r4683205253
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124163134.tcquagWULTf_O5YUOFeDUQCNej6JNcSYOYEx9bjbEc0@z>

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -12,30 +13,87 @@
> [...]
>    };
>  
> +  # Upstream targets Flatpak, so point its /app and development paths at $out.
> +  postPatch = ''
> +    # Always take the Flatpak branch for the locale directory, as the other
> +    # branch looks in ./locale relative to the working directory.
> +    substituteInPlace src/main.rs \
> +      --replace-fail 'std::env::var("FLATPAK_ID").is_ok()' 'true' \

https://github.com/tobagin/karere/blob/aa9f6421bbfe9fc54468f8bcd5df103010a95030/src/main.rs#L322-L328
