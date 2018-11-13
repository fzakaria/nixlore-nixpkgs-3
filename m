From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ffmpeg: misc cleanups
Date: Tue, 13 Nov 2018 23:22:02 +0000
Message-ID: <50220.rc233261510@nixpkgs.nixlore.dev>
In-Reply-To: <50220.rc233046039@nixpkgs.nixlore.dev>
References: <50220@nixpkgs.nixlore.dev> <50220.rc233046039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50220#discussion_r233261510
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/acoustid-fingerprinter/default.nix b/pkgs/tools/audio/acoustid-fingerprinter/default.nix
> @@ -15,10 +15,13 @@ stdenv.mkDerivation rec {
> [...]
> -    sha256 = "15hm9knrpqn3yqrwyjz4zh2aypwbcycd0c5svrsy1fb2h2rh05jk";
> -  }) ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://bitbucket.org/acoustid/acoustid-fingerprinter/commits/632e87969c3a5562a5d4842b03613267ba6236b2/raw";
> +      sha256 = "15hm9knrpqn3yqrwyjz4zh2aypwbcycd0c5svrsy1fb2h2rh05jk";
> +    })
> +    ./ffmpeg.patch

I wrote it myself so _this is_ the source :laughing: I would probably need to re-work it a bit before sending upstream so that it works with older versions too.
