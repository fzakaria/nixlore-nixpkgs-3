From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Sun, 05 Apr 2020 13:11:18 +0000
Message-ID: <83896.rc403700023@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401378257@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401378257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r403700023
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -592,41 +583,17 @@ let
> [...]
> -      repo = "pthreads";
> -      rev = "4d1c2483ceb459ea4284db4eb06646d5715e7154";
> -      sha256 = "07kdxypy0bgggrfav2h1ccbv67lllbvpa3s3zsaqci0gq4fyi830";
> -    };
> -
> -    buildInputs = with pkgs; [ pcre2.dev ];
> -  };
> -

Pthreads builds now for me on php72 and php73 but not php74. And it is archived by upstream: https://github.com/krakjoe/pthreads

So it doesn't seem to be supported or updated anymore. So I'll drop that one for now unless you have a patch for it that works on all versions.
