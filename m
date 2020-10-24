From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Sat, 24 Oct 2020 10:36:26 +0000
Message-ID: <49080.rc511386823@nixpkgs.nixlore.dev>
In-Reply-To: <49080.patch.6ba1fcf9701d@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev> <49080.patch.6ba1fcf9701d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#discussion_r511386823
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hybridreverb2/default.nix b/pkgs/applications/audio/hybridreverb2/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +let
> +  pname = "HybridReverb2";
> +  version = "2.1.1";
> +  owner = "jpcima";
> +  DBversion = "1.0.0";
> +in
> +
> +stdenv.mkDerivation rec {

`rec` is probably not needed, since you have a let block. I have not thoroughly checked though.
