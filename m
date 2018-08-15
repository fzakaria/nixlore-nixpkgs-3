From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 14:08:11 +0000
Message-ID: <45055.rc210280065@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210267130@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210267130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210280065
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slack-cli/wrapper.nix b/pkgs/tools/networking/slack-cli/wrapper.nix
> @@ -12,4 +12,10 @@ writeShellScriptBin "slack" ''
>  
>    export PATH=${lib.makeBinPath [ curl jq ]}:"$PATH"
>    exec ${slack-cli}/bin/slack "$@"
> -''
> +'') // {

It doesn't need to be 2 packages at all: Just "insert" the wrapper into the original derivation like this: `ln -s ${wrapper}/bin/slack-cli $out/bin/slack-cli`, while moving the original slack-cli binary to `$out/bin/.slack-cli-wrapped_`
