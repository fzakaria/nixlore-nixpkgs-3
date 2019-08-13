From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 02:38:36 +0000
Message-ID: <66540.rc313200882@nixpkgs.nixlore.dev>
In-Reply-To: <66540.rc313123652@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.rc313123652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313200882
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +let
> +  deblibcurl = callPackage ./lib/deblibcurl {};
> +  deblibssl = callPackage ./lib/deblibssl {};
> +  libevent_2_0 = callPackage ./lib/libevent_2_0 {};
> +in stdenv.mkDerivation rec {
> +  version = "1.0.6";
> +  pname = "seadrive-daemon";
> +  name = "${pname}-${version}";

`name = "${pname}-${version}";` is already implied, so as long as you have `pname` and `version` you don't need to declare `name` yourself.
