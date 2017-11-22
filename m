From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Wed, 22 Nov 2017 22:54:24 +0000
Message-ID: <27344.rc152696262@nixpkgs.nixlore.dev>
In-Reply-To: <27344.rc128895585@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.rc128895585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r152696262
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio-ais/default.nix b/pkgs/applications/misc/gnuradio-ais/default.nix
> @@ -12,8 +12,9 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "bistromath";
>      repo = "gr-ais";
> -    rev = "1863d1bf8a7709a8dfedb3ddb8e2b99112e7c872";
> -    sha256 = "1vl3kk8xr2mh5lf31zdld7yzmwywqffffah8iblxdzblgsdwxfl6";
> +    # Upstream PR: https://github.com/bistromath/gr-ais/commit/8502d0252a2a1a9b8d1a71795eaeb5d820684054
> +    "rev" = "8502d0252a2a1a9b8d1a71795eaeb5d820684054";

Not sure where the 2016-08-26 date even originated from as the commit referenced (https://github.com/bistromath/gr-ais/commit/1863d1bf8a7709a8dfedb3ddb8e2b99112e7c872) is on the date I changed it to. 
But yeah I'll add both for clarification
