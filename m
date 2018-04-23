From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Mon, 23 Apr 2018 05:53:04 +0000
Message-ID: <30833.rc183282056@nixpkgs.nixlore.dev>
In-Reply-To: <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183282056
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5097,6 +5097,26 @@ in {
>      };
>    };
>  
> +  keyrings = {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
