From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.44.0 -> 3.15.0
Date: Thu, 23 Apr 2026 04:12:29 +0000
Message-ID: <492506.rc3128301605@nixpkgs.nixlore.dev>
In-Reply-To: <492506.patch.124eba0b5529@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev> <492506.patch.124eba0b5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506#discussion_r3128301605
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260423041229.j8jqr52KBBxs6KXd_EyKK0kQ2N0S8IipZsW6kxxmbwE@z>

> diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
> @@ -48,24 +50,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # member of 'std'"
>    postPatch = ''
> -    substituteInPlace cmake/GoogleCloudCppFeatures.cmake \
> -      --replace-fail \
> -        "bigtable;bigquery;iam;logging;pubsub;spanner;storage" \
> -        "bigtable;bigquery;iam;logging;pubsub;spanner;storage;universe_domain" \
> -
>      sed -e '1i #include <algorithm>' -i google/cloud/testing_util/command_line_parsing.cc

Fyi, this entire `postPatch` can be dropped if/when this is upgraded to v3.4.0 as I got this change upstreamed in googleapis/google-cloud-cpp#16044.
