From: "yeetologist" <yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 17:34:33 +0000
Message-ID: <607250.rc5111350801@nixpkgs.nixlore.dev>
In-Reply-To: <607250.rc5109511538@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.rc5109511538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5111350801
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +      --replace-fail '    std::env::var_os("APPIMAGE")
> +            .map(PathBuf::from)
> +            .or_else(|| std::env::current_exe().ok().map(present))' \
> +        '    std::env::var_os("MDM_PROGRAM")
> +            .map(PathBuf::from)
> +            .or_else(|| std::env::var_os("APPIMAGE").map(PathBuf::from))
> +            .or_else(|| std::env::current_exe().ok().map(present))'
> +  '';

moved edits to `.patch` files
