From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: `set -u` everywhere
Date: Mon, 04 Nov 2019 22:18:46 +0000
Message-ID: <72347.rc342299312@nixpkgs.nixlore.dev>
In-Reply-To: <72347.patch.c5cf0099967e@nixpkgs.nixlore.dev>
References: <72347@nixpkgs.nixlore.dev> <72347.patch.c5cf0099967e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72347#discussion_r342299312
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -9,8 +9,8 @@ _assignFirst() {
>      local varName="$1"
>      local REMOVE=REMOVE # slightly hacky - we allow REMOVE (i.e. not a variable name)
>      shift
> -    while [ $# -ge 1 ]; do
> -        if [ -n "${!1}" ]; then eval "${varName}"="$1"; return; fi
> +	while (( $# )); do

indentation
