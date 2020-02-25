From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Tue, 25 Feb 2020 13:31:33 +0000
Message-ID: <75772.rc383878666@nixpkgs.nixlore.dev>
In-Reply-To: <75772.rc383028462@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.rc383028462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r383878666
X-GitHub-Login: woffs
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

I has to be just a path w/o arg to make sense. I'll leave it in /run/wrappers, it is only referenced in the default-config-file generator.
