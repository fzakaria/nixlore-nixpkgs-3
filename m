From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 2018-02-02 -> 2019-01-30 + udev rules inclusion
Date: Wed, 13 Mar 2019 17:02:42 +0000
Message-ID: <57592.rc265233931@nixpkgs.nixlore.dev>
In-Reply-To: <57592.rc265233238@nixpkgs.nixlore.dev>
References: <57592@nixpkgs.nixlore.dev> <57592.rc265233238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57592#discussion_r265233931
X-GitHub-Login: cleverca22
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

ah, then it would be `cp rules.d/*.rules $out/lib/udev/rules.d/`
