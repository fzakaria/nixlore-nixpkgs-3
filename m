From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DCMTK: init at 3.6.4
Date: Fri, 25 Oct 2019 20:46:46 +0000
Message-ID: <71991.rc339232856@nixpkgs.nixlore.dev>
In-Reply-To: <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
References: <71991@nixpkgs.nixlore.dev> <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71991#discussion_r339232856
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +with stdenv.lib;
> +stdenv.mkDerivation {
> +  pname = "DCMTK";
> +  version = "3.6.4";
> +  src = fetchFromGitHub {
> +      owner = "DCMTK";
> +      repo = "dcmtk";

`repo = pname;`
