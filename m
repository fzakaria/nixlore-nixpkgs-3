From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] github-desktop: add GitHub Desktop to NixOS
Date: Tue, 08 Jan 2019 10:51:57 +0000
Message-ID: <53637.rc245952970@nixpkgs.nixlore.dev>
In-Reply-To: <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev> <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637#discussion_r245952970
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "https://github.com/shiftkey/desktop/releases/download/release-1.5.1-linux2/GitHubDesktop-linux-${version}-linux2.deb";
> +        sha256 = "0nbgv920l9l49046yv8nal990p6nxgsh6fw18bxpflg9h6qi4afq";
> +      }
> +    else
> +      throw "Slack is not supported on ${stdenv.hostPlatform.system}";

This still writes "Slack".

On the other hand, platforms are already listed in `meta.platforms`,  so you don't need to throw here?

Does upstream provide multiple per-arch builds? If it does, I'd propose acessing from an attrset, like in https://github.com/NixOS/nixpkgs/blob/2453b5ea7999218f7af3ea8f0895895b70b21d1e/pkgs/applications/networking/resilio-sync/default.nix#L14-L19, otherwise, just point to the one `x86_64-linux` source unconditionally.
