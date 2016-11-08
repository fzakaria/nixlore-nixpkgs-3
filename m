From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: always enable with-kerberos on darwin
Date: Tue, 08 Nov 2016 18:36:37 +0000
Message-ID: <19387.rc87054210@nixpkgs.nixlore.dev>
In-Reply-To: <19387.patch.1e32c6a205bd@nixpkgs.nixlore.dev>
References: <19387@nixpkgs.nixlore.dev> <19387.patch.1e32c6a205bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19387#discussion_r87054210
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2984,7 +2984,7 @@ in
>    openssh =
>      callPackage ../tools/networking/openssh {
>        hpnSupport = false;
> -      withKerberos = false;
> +      withKerberos = if stdenv.isDarwin then true else false;

why the if statement?
