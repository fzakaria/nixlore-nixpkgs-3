From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aminal: init at 0.7.4
Date: Wed, 28 Nov 2018 19:26:50 +0000
Message-ID: <51163.rc237227355@nixpkgs.nixlore.dev>
In-Reply-To: <51163.patch.9ba423b09a24@nixpkgs.nixlore.dev>
References: <51163@nixpkgs.nixlore.dev> <51163.patch.9ba423b09a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51163#discussion_r237227355
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/aminal/default.nix b/pkgs/applications/misc/aminal/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "liamg";
> +    repo = "aminal";
> +    rev = "v${version}";
> +    sha256 = "0wnzxjlv98pi3gy4hp3d19pwpa4kf1h5rqy03s9bcqdbpb1v1b7v";
> +  };
> +
> +  buildFlagsArray = [ "-ldflags=" "-X ${goPackagePath}/version.Version=${version}" ];

This should be a string and `buildFlags` instead. There's a subtile but important difference between `buildFlags` and `buildFlagsArray`, the first is a space separated string and the second is a bash array. Until [structured builder attributes](https://github.com/NixOS/nix/commit/6de33a9c675b187437a2e1abbcb290981a89ecb1) are supported by the stdenv it's not possible to pass an array to the builder without a bash snippet. eg.

```nix
stdenv.mkDerivation {
  name = "foo";
  preBuild = ''
    buildFlagsArray+=("FOO=bar")
  '';
}
```
