From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrtool: init at 0.15
Date: Sat, 06 Apr 2019 14:10:09 +0000
Message-ID: <56402.rc272796928@nixpkgs.nixlore.dev>
In-Reply-To: <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
References: <56402@nixpkgs.nixlore.dev> <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56402#discussion_r272796928
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/ctrtool/default.nix b/pkgs/tools/archivers/ctrtool/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "ctrtool";
> +  version = "0.15";
> +
> +  src = fetchFromGitHub {
> +    owner  = "profi200";
> +    repo   = "Project_CTR";
> +    rev    = "${version}";

Sorry missed this first time around. Should be `rev = version;`, no need for quoting.
