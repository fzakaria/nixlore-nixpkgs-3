From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Mon, 30 Oct 2017 16:30:07 +0000
Message-ID: <30975.rc147758587@nixpkgs.nixlore.dev>
In-Reply-To: <30975@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#discussion_r147758587
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/shell-builder.nix b/pkgs/build-support/shell-builder.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +stdenv.mkDerivation ({
> +  name = "nix-shell";
> +  phases = ["nobuildPhase"];
> +
> +  buildInputs = mergeInputs' "buildInputs";
> +  nativeBuildInputs = mergeInputs' "nativeBuildInputs";
> +  propagatedBuildInputs = mergeInputs' "propagatedBuildInputs";

You are missing `propagatedNativeBuildInputs`.
