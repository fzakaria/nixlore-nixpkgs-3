From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aqbanking
Date: Fri, 18 Oct 2019 16:16:17 +0000
Message-ID: <71304.rc336569406@nixpkgs.nixlore.dev>
In-Reply-To: <71304.rc336560701@nixpkgs.nixlore.dev>
References: <71304@nixpkgs.nixlore.dev> <71304.rc336560701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71304#discussion_r336569406
X-GitHub-Login: dpaetzel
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

I would really like to have this PR go through, too :wink: 

The link per se is stable but their server is down pretty often (multiple times per hour, each for several minutes—at least when I tried to create this PR myself two week ago).

We need the beta because of PSD2 being in effect; IIRC the non-beta builds do not yet support the new interface (which makes them entirely unusable, as in, you can't connect to any bank).

EDIT: I misread, didn't know that 5.99.41 is out already. Sorry!
