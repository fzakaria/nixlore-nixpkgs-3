From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode: init at 2.5
Date: Thu, 28 Sep 2017 07:28:21 +0000
Message-ID: <29891.rc141543877@nixpkgs.nixlore.dev>
In-Reply-To: <29891.patch.be1209918bef@nixpkgs.nixlore.dev>
References: <29891@nixpkgs.nixlore.dev> <29891.patch.be1209918bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29891#discussion_r141543877
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/unicode/default.nix b/pkgs/tools/misc/unicode/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace "$out/bin/.unicode-wrapped" \
> +      --replace "/usr/share/unicode/UnicodeData.txt" "$ucdtxt"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "display unicode character properties";

Capitalize display
