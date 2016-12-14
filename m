From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add 'extraQemuOpts' to makeTest
Date: Wed, 14 Dec 2016 22:19:34 +0000
Message-ID: <21098.rc92502933@nixpkgs.nixlore.dev>
In-Reply-To: <21098.patch.9c64719b6227@nixpkgs.nixlore.dev>
References: <21098@nixpkgs.nixlore.dev> <21098.patch.9c64719b6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21098#discussion_r92502933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -74,6 +74,7 @@ rec {
>      , makeCoverageReport ? false
>      , enableOCR ? false
>      , name ? "unnamed"
> +    , extraQemuOpts ? null # Extra options for QEMU passed to all VM's. String expected

Would a list works here/make sense? There would be also escapeShellArgs (with an trailing `s`).
