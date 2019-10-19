From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aqbanking
Date: Sat, 19 Oct 2019 16:54:28 +0000
Message-ID: <71304.rc336745006@nixpkgs.nixlore.dev>
In-Reply-To: <71304.rc336560701@nixpkgs.nixlore.dev>
References: <71304@nixpkgs.nixlore.dev> <71304.rc336560701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71304#discussion_r336745006
X-GitHub-Login: thorstenweber83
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

@aszlig 
When creating the pr upstream wasn't reachable at all.
Now it's better and i updated the pr to reflect your concerns about 3rd party sources.
I also have the impression that PSD2 is only supported by the beta versions.
I understand your concerns about using beta releases.
But not being able to use aqbanking at all is worse than not being able to verify the signature in my opinion.
When there is a usable non-beta release we should of course go back to using that.
