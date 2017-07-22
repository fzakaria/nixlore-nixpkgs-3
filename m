From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 22 Jul 2017 16:36:27 +0000
Message-ID: <27344.rc128900225@nixpkgs.nixlore.dev>
In-Reply-To: <27344.rc128895585@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.rc128895585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r128900225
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

[1863d1b](https://github.com/bistromath/gr-ais/commit/1863d1bf8a7709a8dfedb3ddb8e2b99112e7c872) (Dec 20, 2015) is the newest commit on the repo, which is "unversioned"
[8502d02](https://github.com/bistromath/gr-ais/pull/18/commits/8502d0252a2a1a9b8d1a71795eaeb5d820684054) is just my pr that fixes a linking issue on top of the above. 
Although the version didn't change, should I change the version to the correct date? ("2015-12-20", the last commit to master)
