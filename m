From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpmyroom: init at 11.1.0.0508
Date: Tue, 03 Sep 2019 16:01:19 +0000
Message-ID: <63125.rc320353661@nixpkgs.nixlore.dev>
In-Reply-To: <63125.rc319742609@nixpkgs.nixlore.dev>
References: <63125@nixpkgs.nixlore.dev> <63125.rc319742609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63125#discussion_r320353661
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hpmyroom/default.nix b/pkgs/applications/networking/hpmyroom/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = {
> +    description = "Client for HPE's MyRoom web conferencing solution";
> +    maintainers = with lib.maintainers; [ johnazoidberg ];
> +    license = lib.licenses.unfree;
> +    homepage = "https://myroom.hpe.com";
> +    # TODO: A Darwin binary is available upstream
> +    platforms = [ "x86_64-linux" ];
> +    hydraPlatforms = [];

Yes, it will refuse to evaluate it when unfree. So it's unneeded.
