From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: fix build
Date: Mon, 06 Apr 2020 00:43:47 +0000
Message-ID: <84301.rc403782255@nixpkgs.nixlore.dev>
In-Reply-To: <84301.rc403663690@nixpkgs.nixlore.dev>
References: <84301@nixpkgs.nixlore.dev> <84301.rc403663690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84301#discussion_r403782255
X-GitHub-Login: marsam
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

that is weird, for me `test_setting_with_eval` was failing on NixOS, and `test_string__month_day_hour_minute_second` was only failing on Darwin.

I'm going to see if `test_setting_with_eval` fails on OfBorg and update accordingly
