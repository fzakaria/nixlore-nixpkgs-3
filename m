From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: init at 2016-05-14
Date: Mon, 30 Jan 2017 01:40:19 +0000
Message-ID: <22283.rc98371361@nixpkgs.nixlore.dev>
In-Reply-To: <22283.patch.0ecde73b9119@nixpkgs.nixlore.dev>
References: <22283@nixpkgs.nixlore.dev> <22283.patch.0ecde73b9119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22283#discussion_r98371361
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/siji/default.nix b/pkgs/data/fonts/siji/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "siji-${date}";
> +  date = "2016-05-14";
> +
> +  src = fetchgit {

`fetchFromGitHub` is preferred (as it fetches less):
```nix
fetchFromGitHub {
  owner = "stark";
  repo = "siji";
  rev = "95369afac3e661cb6d3329ade5219992c88688c1";
  sha256 = "...";
}
```
