From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logisim: use better jar wrapper, closes #23068
Date: Sat, 25 Feb 2017 09:08:37 +0000
Message-ID: <23075.rc103075085@nixpkgs.nixlore.dev>
In-Reply-To: <23075.patch.74b10ed1c6ea@nixpkgs.nixlore.dev>
References: <23075@nixpkgs.nixlore.dev> <23075.patch.74b10ed1c6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23075#discussion_r103075085
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/logisim/default.nix b/pkgs/applications/science/logic/logisim/default.nix
> @@ -12,16 +12,11 @@ stdenv.mkDerivation {
>    
>    phases = [ "installPhase" ];
>    
> +  buildInputs = [makeWrapper jre];

`makeWrapper` should be in `nativeBuildInputs` and `jre` shouldn't be needed as a build input at all because it is directly referenced in the wrapper you're creating.
