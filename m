From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyloggingpp: init at 9.95.0
Date: Tue, 10 Oct 2017 12:21:16 +0000
Message-ID: <30256.rc143709696@nixpkgs.nixlore.dev>
In-Reply-To: <30256.rc143610271@nixpkgs.nixlore.dev>
References: <30256@nixpkgs.nixlore.dev> <30256.rc143610271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30256#discussion_r143709696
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

If I’m the only user I can leave it defined as a local package called from my `config.nix`, but I don’t see much point in having an unusable configuration in nixpkgs. I suppose the required override is shorter than the package definition, but adding something in a known broken state seems unhelpful.
