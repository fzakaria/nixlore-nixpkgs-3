From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 0.9.1 -> 0.9.4
Date: Sun, 21 Oct 2018 20:19:11 +0000
Message-ID: <48691.rc226876534@nixpkgs.nixlore.dev>
In-Reply-To: <48691.rc226618442@nixpkgs.nixlore.dev>
References: <48691@nixpkgs.nixlore.dev> <48691.rc226618442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48691#discussion_r226876534
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dragonfly-reverb/default.nix b/pkgs/applications/audio/dragonfly-reverb/default.nix
> @@ -5,8 +5,8 @@ stdenv.mkDerivation rec {
>  
>    src = fetchgit {

You would need to set `fetchSubmodules` to true like:
```nix
  src = fetchFromGitHub {
    owner = "michaelwillis";
    repo = "dragonfly-reverb";
    rev = "0.9.3";
    sha256 = "<hash>";
    fetchSubmodules = true;
  };
```
SHA hash might need to be recomputed
