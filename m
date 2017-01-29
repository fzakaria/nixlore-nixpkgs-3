From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Sun, 29 Jan 2017 14:18:19 +0000
Message-ID: <22054.rc98353919@nixpkgs.nixlore.dev>
In-Reply-To: <22054.rc97377494@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.rc97377494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r98353919
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> +  version = "1.2.0";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "trezord-${version}";
> +
> +  src = fetchgit {

`fetchgit` should only be necessary if you need submodules. Can you elaborate on the build error?
