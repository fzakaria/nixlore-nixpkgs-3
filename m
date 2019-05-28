From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qView: init at 2.0
Date: Tue, 28 May 2019 19:41:31 +0000
Message-ID: <62161.rc288270504@nixpkgs.nixlore.dev>
In-Reply-To: <62161.patch.6f07f1598f15@nixpkgs.nixlore.dev>
References: <62161@nixpkgs.nixlore.dev> <62161.patch.6f07f1598f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62161#discussion_r288270504
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qview/default.nix b/pkgs/applications/graphics/qview/default.nix
> @@ -0,0 +1,22 @@
> +{stdenv, fetchFromGitHub, qmake}:
> +stdenv.mkDerivation rec {
> +  name = "qview-${version}";
> +  version = "2.0";
> +  src = fetchFromGitHub {
> +    owner = "jurplel";
> +    repo = "qView";
> +    rev = "${version}";

`rev = version;` works.
