From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Tue, 25 Feb 2020 13:14:49 +0000
Message-ID: <75772.rc383869957@nixpkgs.nixlore.dev>
In-Reply-To: <75772.rc383028462@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.rc383028462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r383869957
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

> $SENDMAIL is just used to set the default path in the generated config file. NNCP default is /usr/sbin/sendmail, so /run/wrappers/bin/sendmail, which is just a wrapper for the system MTA (if installed) in NixOS, seems to be the best choice here.

I see. You are right that if it's an optional feature that's using this workaround, we shouldn't constraint users of this package to have a derivation of `sendmail` in their `/nix/store/`. But you should be aware that you are choosing a very specific Nix-like path to be embedded in the executable. If you are absolutely sure that this is configurable, you can mark this conversation as resolved.
