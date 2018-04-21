From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: init at 0.9.1
Date: Sat, 21 Apr 2018 18:44:53 +0000
Message-ID: <38806.rc183216329@nixpkgs.nixlore.dev>
In-Reply-To: <38806.rc183216271@nixpkgs.nixlore.dev>
References: <38806@nixpkgs.nixlore.dev> <38806.rc183216271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38806#discussion_r183216329
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dragonfly-reverb/default.nix b/pkgs/applications/audio/dragonfly-reverb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "dragonfly-reverb-${src.rev}";
> +
> +  src = fetchgit {
> +    url = "https://github.com/michaelwillis/dragonfly-reverb";
> +    rev = "0.9.0";
> +    deepClone = true;

I was able to build the packages without this option.
