From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemtap: init at 51b7ca
Date: Fri, 16 Sep 2016 19:08:09 +0000
Message-ID: <18658.rc79232589@nixpkgs.nixlore.dev>
In-Reply-To: <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
References: <18658@nixpkgs.nixlore.dev> <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18658#discussion_r79232589
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +in runCommand "systemtap-${kernel.version}-${version}" {
> +  inherit stapBuild kernelBuildDir;
> +  buildInputs = [ makeWrapper ];
> +  meta = with kernel.stdenv.lib; {
> +    homepage = https://sourceware.org/systemtap/;
> +    repositories.git = git://sourceware.org/git/systemtap.git;

Maybe reuse `url` here
