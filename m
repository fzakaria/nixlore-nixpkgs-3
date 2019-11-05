From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixos integration test ports
Date: Tue, 05 Nov 2019 19:11:43 +0000
Message-ID: <72835.rc342746151@nixpkgs.nixlore.dev>
In-Reply-To: <72835.rc342742556@nixpkgs.nixlore.dev>
References: <72835@nixpkgs.nixlore.dev> <72835.rc342742556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72835#discussion_r342746151
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -655,6 +655,27 @@ def wait_for_x(self):
>                  if status == 0:
>                      return
>  
> +    def get_window_names(self):
> +        return self.succeed(
> +            r"xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'"

hey @worldofpeace, thank you for the suggestion. It surely makes sense to use better alternatives if there are any, but questioning the methods of the perl scripts, researching what other libraries are there and doing things differently for all the 300 tests that have to be ported significantly blows up the amount of work we have to do here.

Can we please discuss such things offline and find consensus on describing in follow-up tickets on how to improve such things once the port is complete - or find people who like to help out on such things?
