From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Mon, 30 Oct 2017 18:02:44 +0000
Message-ID: <30975.rc147785890@nixpkgs.nixlore.dev>
In-Reply-To: <30975.rc147758587@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev> <30975.rc147758587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#discussion_r147785890
X-GitHub-Login: zimbatm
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

Thanks, I didn't know this existed, but makes sense. Fixed in b1118608258 which will be squashed later
