From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: fix build
Date: Sun, 05 Apr 2020 07:47:34 +0000
Message-ID: <84301.rc403663690@nixpkgs.nixlore.dev>
In-Reply-To: <84301.patch.5b17f17f7962@nixpkgs.nixlore.dev>
References: <84301@nixpkgs.nixlore.dev> <84301.patch.5b17f17f7962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84301#discussion_r403663690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -44,7 +44,9 @@ python3.pkgs.buildPythonApplication rec {
>    ];
>  
>    checkPhase = ''
> -    pytest tests
> +    LC_ALL=en_US.utf8 pytest tests \
> +      --deselect=tests/commands_test/misc_cmds_test.py::TestSetCmd::test_setting_with_eval \

I had all the tests pass without these `--deselect` flags - on NixOS. Did you disable them for Darwin?
