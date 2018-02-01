From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Thu, 01 Feb 2018 15:48:06 +0000
Message-ID: <34493.rc165396751@nixpkgs.nixlore.dev>
In-Reply-To: <34493@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#discussion_r165396751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/udocker/default.nix b/pkgs/applications/virtualization/udocker/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "basic user tool to execute simple docker containers in user space without root privileges";
> +    homepage = https://www.gitbook.com/book/indigo-dc/udocker;
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ stdenv.lib.maintainers.bzizou ];
> +    platforms = stdenv.lib.platforms.linux;

Drop `stdenv.lib.` in the 3 lines above
