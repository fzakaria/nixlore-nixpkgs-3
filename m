From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 12:43:29 +0000
Message-ID: <42807.rc202514159@nixpkgs.nixlore.dev>
In-Reply-To: <42807.rc201910203@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.rc201910203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r202514159
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.2.2";
> +
> +  # FIXME: mypy and typing-extensions are intended to produce typing stubs.
> +  # Sadly, they dont go saying `Failed to generate mypy stubs: No module
> +  # named 'google.protobuf.compiler'`
> +  nativeBuildInputs = [ cmake protobufc mypy ];
> +  propagatedBuildInputs = [ typing typing-extensions ];
> +  buildInputs = [ protobuf numpy pytestrunner ];

Done
