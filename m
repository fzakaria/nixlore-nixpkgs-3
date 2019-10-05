From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.11.0 -> 0.14.0
Date: Sat, 05 Oct 2019 18:48:36 +0000
Message-ID: <70485.rc331757691@nixpkgs.nixlore.dev>
In-Reply-To: <70485.patch.5e225b7fd9f6@nixpkgs.nixlore.dev>
References: <70485@nixpkgs.nixlore.dev> <70485.patch.5e225b7fd9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70485#discussion_r331757691
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -1,65 +1,62 @@
> [...]
> +      sha256 = "02zkcq2wl831ayd9qy009xvfx7q80pgycx7mzz9vknwd0nn6dd0n";
> +    };
> +
> +    nativeBuildInputs = [ cmake pkgconfig ];
> +    buildInputs = [ c-ares c-ares.cmake-config grpc openssl protobuf zlib ];
> +
> +    postPatch = ''
> +      sed -e 's,https://github.com/googleapis/googleapis/archive/9c9f778aedde02f9826d2ae5d0f9c96409ba0f25.tar.gz,file://${googleapis},' \

I don't really understand why setting [`-DGOOGLE_CLOUD_CPP_GOOGLEAPIS_URL`](https://github.com/googleapis/cpp-cmakefiles/blob/master/CMakeLists.txt#L42) in `cmakeFlags` doesn't work :-/
