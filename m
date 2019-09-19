From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 14:39:06 +0000
Message-ID: <69088.rc326212122@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326201350@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326201350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326212122
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "webmacs";
> +  version = "0.8";
> +
> +  src = fetchFromGitHub {
> +    owner  = "parkouss";
> +    repo   = "webmacs";
> +    rev    = "d692ae8c2bf82cce854f34cb3d762932fe7fdc8b";

set sha256 to `lib.fakeSha256`, run the build, it'll tell you the hash it was expecting and then you just stick that in
