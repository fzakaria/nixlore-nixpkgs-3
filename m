From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyloggingpp: init at 9.95.0
Date: Tue, 10 Oct 2017 01:00:29 +0000
Message-ID: <30256.rc143611009@nixpkgs.nixlore.dev>
In-Reply-To: <30256.rc143610271@nixpkgs.nixlore.dev>
References: <30256@nixpkgs.nixlore.dev> <30256.rc143610271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30256#discussion_r143611009
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/easyloggingpp/default.nix b/pkgs/development/libraries/easyloggingpp/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "muflihun";
> +    repo = "easyloggingpp";
> +    rev = "v${version}";
> +    sha256 = "0gzmznw6ffag9x55lixxffy6x7mvb7691x0md4q9rbh88zkws7kq";
> +  };
> +  nativeBuildInputs = [cmake];
> +  buildInputs = [gtest];
> +  cmakeFlags = [ "-Dtest=ON" "-Dbuild_static_lib=ON" ];

Okay, that would perhaps make the project's supported usage (either add the source to your project or the static library) not work for nixpkgs.
