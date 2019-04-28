From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Sun, 28 Apr 2019 14:53:42 +0000
Message-ID: <59718.rc279198334@nixpkgs.nixlore.dev>
In-Reply-To: <59718.rc275889885@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.rc275889885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279198334
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej-bin/default.nix b/pkgs/applications/editors/bluej-bin/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, makeWrapper, unzip, jetbrains
> +}:
> +let
> +  version = "414";

Clarification:
```
stdenv.mkDerivation rec {
  version = "414";
  pname = "bluej-bin";
  src = fetchurl {
    url = "https://www.bluej.org/download/files/BlueJ-linux-${version}.deb";
    sha512 = "c9c5c905d6dcf4388fe1423179be836ad8d35a4d197e53706a5764d9192c439aa60b80a28b87222b9f16ed1534d7a7768d924fc06ddd95107aea3cb00570c22a";
  };
```

Added missing `rec` and changed `name` to `pname`.
