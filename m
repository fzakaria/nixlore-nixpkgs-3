From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-terminal: Init at 2.3.3
Date: Sun, 09 Apr 2017 13:08:21 +0000
Message-ID: <24768.rc110540893@nixpkgs.nixlore.dev>
In-Reply-To: <24768.patch.273f1e56af04@nixpkgs.nixlore.dev>
References: <24768@nixpkgs.nixlore.dev> <24768.patch.273f1e56af04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24768#discussion_r110540893
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deepin-terminal/default.nix b/pkgs/applications/misc/deepin-terminal/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "deepin-terminal-${version}";
> +  version = "2.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxdeepin";
> +    repo = "deepin-terminal";
> +    rev = "${version}";

Strictly speaking, you can do `rev = version` here.
