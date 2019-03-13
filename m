From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 2018-02-02 -> 2019-01-30 + udev rules inclusion
Date: Wed, 13 Mar 2019 17:01:34 +0000
Message-ID: <57592.rc265233449@nixpkgs.nixlore.dev>
In-Reply-To: <57592.rc265233238@nixpkgs.nixlore.dev>
References: <57592@nixpkgs.nixlore.dev> <57592.rc265233238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57592#discussion_r265233449
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
> @@ -18,6 +18,11 @@ pythonPackages.buildPythonApplication rec {
>      wrapProgram "$out/bin/solaar-cli" \
>        --prefix PYTHONPATH : "$PYTHONPATH" \
>        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
> +
> +    mkdir -p $out/lib/udev/rules.d
> +    for f in rules.d/*.rules; do
> +      cp "$f" $out/lib/udev/rules.d/

there's an install.sh in the directory :)

https://github.com/pwr/Solaar/tree/master/rules.d
