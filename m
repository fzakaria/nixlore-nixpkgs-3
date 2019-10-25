From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 25 Oct 2019 13:09:50 +0000
Message-ID: <68327.rc339043602@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc336288561@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc336288561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r339043602
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +  user = "moin";
> +  group = "moin";
> +
> +  uLit = s: ''u"${s}"'';
> +  indentLines = n: str: concatMapStrings (line: "${fixedWidthString n " " " "}${line}\n") (splitString "\n" str);
> +
> +  moinCliWrapper = wikiIdent: pkgs.writeShellScriptBin "moin-${wikiIdent}" ''
> +    ${pkgs.su}/bin/su -s ${pkgs.runtimeShell} -c "${pkg}/bin/moin --config-dir=/var/lib/moin/${wikiIdent}/config $*" ${user}

I wanted to make setting up simple instance as easy as possible, not sure whether a script that just adds single argument to the `moin` cli helps with that. For maximum flexibility the `moin` cli is added to `systemPackages` as well.

Or did you mean to use sudo with some default rules instead?
