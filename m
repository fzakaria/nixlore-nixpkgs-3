From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 01 Nov 2019 14:39:29 +0000
Message-ID: <68327.rc341600657@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc336288561@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc336288561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r341600657
X-GitHub-Login: aanderse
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

Personally I don't like the approach taken here (a script using `su`) and my preference would certainly be to document setting up access via `sudo` rules. I want to be clear on this point what I state is only my **opinion**, and not a hard requirement preventing this PR from being merged. You may take either approach.
