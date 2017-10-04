From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastlane: init at 2.60.1
Date: Wed, 04 Oct 2017 07:58:57 +0000
Message-ID: <30074.rc142603101@nixpkgs.nixlore.dev>
In-Reply-To: <30074.patch.d7e454377fe8@nixpkgs.nixlore.dev>
References: <30074@nixpkgs.nixlore.dev> <30074.patch.d7e454377fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30074#discussion_r142603101
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fastlane/default.nix b/pkgs/tools/admin/fastlane/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +bundlerEnv rec {
> +  inherit ruby;
> +  pname = "fastlane";
> +  gemdir = ./.;
> +
> +  meta = with lib; {
> +    description = "fastlane is a tool for iOS and Android developers to automate tedious tasks like generating screenshots, dealing with provisioning profiles, and releasing your application.";

Description should not start with the package name and should probably be shorter. Maybe something like `"A tool to automate building and releasing iOS and Android apps"`? (You can set `longDescription` for longer descriptions if you'd like.)
