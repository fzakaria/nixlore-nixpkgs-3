From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: autodetect nix toolchain instead of Xcode one on macOS
Date: Tue, 16 Jul 2019 12:43:21 +0000
Message-ID: <56033.c511799691@nixpkgs.nixlore.dev>
In-Reply-To: <56033@nixpkgs.nixlore.dev>
References: <56033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56033#issuecomment-511799691
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix hacks disable the environment sanitisation logic in Bazel, which means Bazel will reuse cached results regardless of whether they used environment variables that changed in the meantime or not. That should be ok as long as we never use Bazel to cache outputs within nix, which is a reasonable assumption since we would be using the nix store to cache outputs anyway.
