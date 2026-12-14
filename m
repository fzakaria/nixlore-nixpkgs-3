From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.44.0 -> 3.15.0
Date: Mon, 14 Dec 2026 13:21:20 +0000
Message-ID: <492506.rc4913604682@nixpkgs.nixlore.dev>
In-Reply-To: <492506.rc4900290343@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev> <492506.rc4900290343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506#discussion_r4913604682
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214132120.EFAn71I_iTFNcRj4bCv8JckU-qT6cO0T-GQT-APEYZQ@z>

> diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
> @@ -74,14 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    abseil-cpp
>      crc32c
>      (curl.override { inherit openssl; })
>      grpc
> +    gtest

gtest is here because google-cloud-cpp installs and exports its mock target: https://github.com/googleapis/google-cloud-cpp/blob/v3.14.2/google/cloud/google_cloud_cpp_common.cmake#L288-L290

gbenchmark is in `buildInputs` because we always build the tests and benchmarks, even when `doCheck = false;`. We do that to catch compile / link errors.
