From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Tue, 12 Jan 2021 21:43:38 +0000
Message-ID: <85842.rc556114836@nixpkgs.nixlore.dev>
In-Reply-To: <85842.rc556089960@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.rc556089960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r556114836
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/whitebophir/default.nix b/pkgs/servers/web-apps/whitebophir/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      ;
> +
> +  # The whitebophir package attribute key changes for each release. Get it out
> +  # programatically instead.
> +  whitebophir = findValue
> +    (k: v: v.packageName == "whitebophir")
> +    (throw "whitebophir not found")
> +    nodePackages

Oh, very nice! This greatly simplifies the build expression. Thank you!
