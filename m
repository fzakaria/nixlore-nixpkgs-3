From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix succeed() with multiple commands
Date: Mon, 11 Nov 2019 06:36:29 +0000
Message-ID: <73189.rc344573888@nixpkgs.nixlore.dev>
In-Reply-To: <73189.patch.a8e9a93493bc@nixpkgs.nixlore.dev>
References: <73189@nixpkgs.nixlore.dev> <73189.patch.a8e9a93493bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73189#discussion_r344573888
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -389,7 +390,7 @@ def succeed(self, *commands):
>                      raise Exception(
>                          "command `{}` failed (exit code {})".format(command, status)
>                      )
> -                return output
> +        return output

the original perl code does `$res .= $out;` and then in the end `return $res`. We should do this accumulation, too.
