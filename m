From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-mpd: init at 1.1.0
Date: Sat, 28 Sep 2019 18:41:07 +0000
Message-ID: <69877.rc329322013@nixpkgs.nixlore.dev>
In-Reply-To: <69877.patch.499deedb8659@nixpkgs.nixlore.dev>
References: <69877@nixpkgs.nixlore.dev> <69877.patch.499deedb8659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69877#discussion_r329322013
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rofi-mpd/default.nix b/pkgs/applications/audio/rofi-mpd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    description = "A rofi menu for interacting with MPD written in Python";
> +    homepage = "https://github.com/JakeStanger/Rofi_MPD";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jakestanger ];
> +    platforms = platforms.all;
> +  };
> +
> +  doCheck = false;

generally meta is the last thing in an expression, i would move doCheck between propagatedBuildInputs and meta
