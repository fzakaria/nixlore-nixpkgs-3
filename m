From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 05 Mar 2020 06:00:52 +0000
Message-ID: <80402.rc388092283@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r388092283
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    runHook postUnpack
> +  '';
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    # fixup desktop file
> +    desktop-file-edit \

if you use desktop-file-install , you can move all in installPhase.
