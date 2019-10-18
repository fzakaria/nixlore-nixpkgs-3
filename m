From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aqbanking
Date: Fri, 18 Oct 2019 15:54:44 +0000
Message-ID: <71304.rc336560701@nixpkgs.nixlore.dev>
In-Reply-To: <71304.patch.93b2c9ef59d4@nixpkgs.nixlore.dev>
References: <71304@nixpkgs.nixlore.dev> <71304.patch.93b2c9ef59d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71304#discussion_r336560701
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aqbanking/default.nix b/pkgs/development/libraries/aqbanking/default.nix
> @@ -1,31 +1,45 @@
> [...]
> -    inherit sha256;
> +  version = "5.99.40beta";
> +
> +  src = fetchFromGitHub {
> +    owner = "aqbanking";
> +    repo = "aqbanking";
> +    rev = version;
> +    sha256 = "1p80cmzy2c0k17vknpsywr9ywimak09y3lvyhvc3dyqfcr0xnbm9";

Why not use something like https://www.aquamaniac.de/rdm/attachments/download/207/aqbanking-5.99.41beta.tar.gz (btw. 5.99.41 is out) here? The tarballs seem to have stable links and even if they become unstable, we have a tarball mirror at https://tarballs.nixos.org/. Using a mirror from someone other than the original maintainer really opens up another possibility where malicious code can be injected (especially cruicial if it comes to online banking).

There is also another issue with beta versions, because as far as I can see only the stable releases are signed and I usually verify these signatures (in this case manuall) when updating, so what's the reason why kmymoney wants the beta?
