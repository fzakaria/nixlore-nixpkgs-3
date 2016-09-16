From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemtap: init at 51b7ca
Date: Fri, 16 Sep 2016 14:31:47 +0000
Message-ID: <18658.rc79181208@nixpkgs.nixlore.dev>
In-Reply-To: <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
References: <18658@nixpkgs.nixlore.dev> <18658.patch.59ccacbcd3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18658#discussion_r79181208
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  mkdir -p $out/bin
> +  for bin in $stapBuild/bin/*; do # hello emacs */
> +    ln -s $bin $out/bin/$(basename $bin)
> +  done
> +  rm $out/bin/stap
> +  makeWrapper $stapBuild/bin/stap $out/bin/stap \
> +    --add-flags "-r $kernelBuildDir" \
> +    --prefix PATH : ${kernel.stdenv.cc.cc}/bin:${elfutils}/bin:${gnumake}/bin

This could use `lib.makeBinPath`
