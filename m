From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Tue, 17 Jul 2018 07:40:31 +0000
Message-ID: <36621.rc202921323@nixpkgs.nixlore.dev>
In-Reply-To: <36621.rc175289909@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev> <36621.rc175289909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#discussion_r202921323
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    requests
> +    colorlog
> +    pyprind
> +  ]);
> +
> +  makeWrapperArgs = [
> +    "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
> +    "--set PYTHONPATH \"$PYTHONPATH\""

Makes sense, because the Python packages you've added are not included in `propagatedBuildInputs`. We use that attribute also for indicating they're run-time dependencies.
