From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 16:10:29 +0000
Message-ID: <85827.rc550520354@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550397741@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550397741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550520354
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +    patches = oilPatches;
> +
> +    buildInputs = [ readline cmark py-yajl makeWrapper ];
> +
> +    nativeBuildInputs = [ re2c file ];
> +
> +    # runtime deps
> +    propagatedBuildInputs = with python27.pkgs; [ python27 six typing ];

@SuperSandro2000 Do you know if/how that should affect `disabled = !pythonPackages.isPy27;` (ex: https://github.com/NixOS/nixpkgs/pull/85827/files#diff-f19dcdf25b44e15017ea999a1f918bb8f0485bf41e700a6b557e5b7c5c319669R41)?
