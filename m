From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 02:23:39 +0000
Message-ID: <85827.rc550378706@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550364414@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550364414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550378706
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    preFixup = ''
> +      pushd $out
> +      ${lib.concatStringsSep "\n" (makeCommands solutions)}
> +      popd
> +    '';
> +  }));
> +in
> +lib.extendDerivation true passthru self

It implements the resholvePackage function (i.e., as used in https://github.com/NixOS/nixpkgs/pull/107182/files)
