From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkcert: 1.4.0 -> 1.4.1
Date: Sun, 24 Nov 2019 20:00:12 +0000
Message-ID: <73395.c557922391@nixpkgs.nixlore.dev>
In-Reply-To: <73395@nixpkgs.nixlore.dev>
References: <73395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73395#issuecomment-557922391
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response
>what was the original motivation from going from a module to package in the last bump?

`buildGoModule` is a fixed-output derivation which which might not be preferable https://github.com/NixOS/nix/issues/2270; when a package vendorizes its dependencies (`vendor` directory) we can use `buildGoPackage` without holding a `deps.nix`.
mkcert recently embraced go modules, and removed its [vendorized dependencies](https://github.com/FiloSottile/mkcert/commit/71aa64e8748a2906d0c1ad0104bc4ebe44f206a4)
