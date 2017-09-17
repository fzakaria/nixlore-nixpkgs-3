From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: init at version 17.9.10.82
Date: Sun, 17 Sep 2017 02:54:16 +0000
Message-ID: <29478.rc139300081@nixpkgs.nixlore.dev>
In-Reply-To: <29478.patch.2946d9f64d7e@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev> <29478.patch.2946d9f64d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478#discussion_r139300081
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/roswell/default.nix b/pkgs/development/tools/misc/roswell/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit, autoconf, automake, curl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "roswell-${version}";
> +  version = "17.9.10.82";
> +
> +  src = fetchgit {

Use `fetchFromGitHub`?

``` nix
{
  src = fetchFromGitHub {
    owner = "roswell";
    repo = "roswell";
    rev = "v${version}";
  };
}
```

Also `fetchFromGitHub` should be imported at the top instead of `fetchgit`, and may also need a different `sha256` (not sure).
