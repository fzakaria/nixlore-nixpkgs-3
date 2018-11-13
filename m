From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 11:45:07 +0000
Message-ID: <50302.rc233004208@nixpkgs.nixlore.dev>
In-Reply-To: <50302.r174321145@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev> <50302.r174321145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#discussion_r233004208
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/test.c b/pkgs/build-support/libredirect/test.c
> @@ -55,5 +55,5 @@ int main(void)
>      /* If all goes well, this is never reached because test_execv() replaces
>       * the current process.
>       */
> -    return 0;
> +    return 1;

This doesn't really matter here, because if the `execv` fails the program is aborted. I used `0` here in a way of saying "all of the tests ran though successfully" and we might want to use 0 again if we'd refactor `test_execv` to fork (hence it's not order-specific anymore).
