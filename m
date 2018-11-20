From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 18:44:09 +0000
Message-ID: <50851.rc235124259@nixpkgs.nixlore.dev>
In-Reply-To: <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev> <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#discussion_r235124259
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchurl, ccache, qmake, qtbase, qtwebkit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "mindforger-${version}";
> +  version = "1.48.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/dvorka/mindforger/releases/download/1.48.0/mindforger_${version}.tgz";

That looks weird, but it's not your fault. Upstream has a creative use of tags >;<
