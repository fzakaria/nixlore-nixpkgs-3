From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyloggingpp: init at 9.95.0
Date: Tue, 10 Oct 2017 22:57:31 +0000
Message-ID: <30256.rc143874787@nixpkgs.nixlore.dev>
In-Reply-To: <30256.rc143610271@nixpkgs.nixlore.dev>
References: <30256@nixpkgs.nixlore.dev> <30256.rc143610271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30256#discussion_r143874787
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

It doesn’t naively build as shared. The purpose of the library is that this used to be a single-header package, but compile times were bad. They moved what they could into a C++ source file so some parts could be compiled once for each project, or once altogether if you link the static library.

I’ll take another whack at resolving the linking problems I saw when trying to switch it to shared.
