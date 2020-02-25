From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Tue, 25 Feb 2020 06:15:06 +0000
Message-ID: <75772.rc383677013@nixpkgs.nixlore.dev>
In-Reply-To: <75772.rc383028462@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.rc383028462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r383677013
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  preConfigure = ''
> +    export GOCACHE=$PWD/.cache
> +  '';
> +
> +  makeFlags = [
> +    "PREFIX=$$out"
> +    "CFGPATH=/etc/nncp.hjson"
> +    "SENDMAIL=/run/wrappers/bin/sendmail"

I can see that the `sendmail` executable path is embedded in the resulting executable, according to this: https://github.com/jgoerzen/nncp/blob/46be2c9c706cd824fe78404bace49c88ec236bdd/Makefile#L21

Is this path configurable somehow from the program? If not, I'd test the program (with whatever is related to this sendmail feature) while using Nix's `sendmail`. Try it with a non absolute path as well.
