From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musly: init at unstable-2017-04-26
Date: Tue, 12 Mar 2019 15:09:30 +0000
Message-ID: <57389.rc264728217@nixpkgs.nixlore.dev>
In-Reply-To: <57389.rc264713820@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev> <57389.rc264713820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389#discussion_r264728217
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musly/default.nix b/pkgs/applications/audio/musly/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, cmake, eigen, libav_all }:
> +stdenv.mkDerivation rec {
> +  name = "musly-${version}";
> +  version = "0.2";
> +  src = fetchFromGitHub {
> +    owner = "dominikschnitzer";
> +    repo = "musly";

I prefer leaving that one unabstracted so that the `fetchFromGitHub` block is copiable on its own.
