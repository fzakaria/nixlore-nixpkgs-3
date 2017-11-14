From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Repackage everything with node2nix
Date: Tue, 14 Nov 2017 13:10:28 +0000
Message-ID: <31655.rc150827373@nixpkgs.nixlore.dev>
In-Reply-To: <31655.patch.9e0f86131f7f@nixpkgs.nixlore.dev>
References: <31655@nixpkgs.nixlore.dev> <31655.patch.9e0f86131f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31655#discussion_r150827373
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airfield/default.nix b/pkgs/tools/networking/airfield/default.nix
> @@ -1,39 +1,72 @@
> [...]
> -  passthru.names = ["Airfield"];
> +  postFixup = ''
> +    chmod +x $out/bin/airfield
> +    wrapProgram $out/bin/airfield \
> +      --set NODE_PATH "${runtimeEnv}/lib/node_modules"
> +  '';
> 
>    meta = {

meta might break
