From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 13 Oct 2016 11:22:51 +0000
Message-ID: <19508.rc83194226@nixpkgs.nixlore.dev>
In-Reply-To: <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev> <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#discussion_r83194226
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -170,6 +170,8 @@ in
>  
>    fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
>  
> +  homeassistant = python3Packages.homeassistant;

if its an application and not a library then it shouldn't be in `python-packages.nix`. See below as well.
