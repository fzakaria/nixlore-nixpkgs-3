From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvirc: init at 5.0.0
Date: Sat, 25 May 2019 01:42:09 +0000
Message-ID: <61976.rc287546735@nixpkgs.nixlore.dev>
In-Reply-To: <61976.patch.8adf033984fb@nixpkgs.nixlore.dev>
References: <61976@nixpkgs.nixlore.dev> <61976.patch.8adf033984fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61976#discussion_r287546735
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/kvirc/default.nix b/pkgs/applications/networking/irc/kvirc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "kvirc-${version}";
> +  version = "5.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kvirc";
> +    repo = "KVIrc";
> +    rev = "${version}";

Please use `rev = version;` instead.
