From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: init
Date: Fri, 13 Oct 2017 21:33:13 +0000
Message-ID: <30397.rc144661428@nixpkgs.nixlore.dev>
In-Reply-To: <30397.rc144657861@nixpkgs.nixlore.dev>
References: <30397@nixpkgs.nixlore.dev> <30397.rc144657861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30397#discussion_r144661428
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/help/help.sh b/pkgs/tools/nix/help/help.sh
> @@ -0,0 +1,58 @@
> [...]
> +}
> +
> +desc_system() {
> +    nixev '(import <nixpkgs> {}).system'
> +}
> +
> +desc_multi_user() {
> +    if test -e /nix/var/nix/daemon-socket; then

What about also checking `test $NIX_REMOTE = daemon` and printing unknown instead if the results are inconsistent
