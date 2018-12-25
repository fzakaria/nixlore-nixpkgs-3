From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move some gnome libs to toplevel
Date: Tue, 25 Dec 2018 23:40:35 +0000
Message-ID: <52879.rc243926777@nixpkgs.nixlore.dev>
In-Reply-To: <52879.patch.51088d7d96cb@nixpkgs.nixlore.dev>
References: <52879@nixpkgs.nixlore.dev> <52879.patch.51088d7d96cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52879#discussion_r243926777
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4834,7 +4834,7 @@ in
>    };
>  
>    pinentry_gnome = res.pinentry.override {
> -    gcr = gnome3.gcr;
> +    gcr = gcr;

Can be changed to `inherit gcr`
