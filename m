From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: support macOS
Date: Tue, 07 May 2019 15:21:12 +0000
Message-ID: <59846.rc281686534@nixpkgs.nixlore.dev>
In-Reply-To: <59846.patch.0f0600f108da@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev> <59846.patch.0f0600f108da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846#discussion_r281686534
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/nixos-test-paths.patch b/pkgs/development/libraries/folly/nixos-test-paths.patch
> @@ -0,0 +1,19 @@
> +--- a/folly/experimental/io/test/FsUtilTest.cpp
> ++++ b/folly/experimental/io/test/FsUtilTest.cpp
> +@@ -50,10 +50,10 @@ TEST(Simple, Path) {
> + }
> +
> + TEST(Simple, CanonicalizeParent) {

Not sure if this is sandbox-safe. Should we just disable this test?
