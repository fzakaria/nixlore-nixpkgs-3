From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 13:27:01 +0000
Message-ID: <45055.rc210267130@nixpkgs.nixlore.dev>
In-Reply-To: <45055.patch.026f49e28c53@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.patch.026f49e28c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210267130
X-GitHub-Login: timokau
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

Personally I'd just inline the wrapper into the main package. Any reason you chose this approach?
