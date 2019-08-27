From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Tue, 27 Aug 2019 07:18:04 +0000
Message-ID: <67507.rc317926904@nixpkgs.nixlore.dev>
In-Reply-To: <67507.patch.b571728081aa@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.patch.b571728081aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r317926904
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/3proxy/default.nix b/pkgs/applications/networking/3proxy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "3proxy";
> +  version = "0.8.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "z3APA3A";
> +    repo = "3proxy";
> +    rev = "${version}";

Tiny nitpick but could be `rev = version;` here
