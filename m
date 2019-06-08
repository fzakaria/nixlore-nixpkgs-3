From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: init at 0.4.0
Date: Sat, 08 Jun 2019 14:25:00 +0000
Message-ID: <62267.rc291808347@nixpkgs.nixlore.dev>
In-Reply-To: <62267.rc291684321@nixpkgs.nixlore.dev>
References: <62267@nixpkgs.nixlore.dev> <62267.rc291684321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62267#discussion_r291808347
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "routinator";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "NLnetLabs";
> +    repo = "routinator";
> +    rev = "${version}";

@0x4A6F Sorry, my bad here. Should actually be `rev = "v${version}";`.
