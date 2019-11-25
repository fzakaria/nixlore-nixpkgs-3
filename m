From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Mon, 25 Nov 2019 20:53:25 +0000
Message-ID: <74066.c558335222@nixpkgs.nixlore.dev>
In-Reply-To: <74066@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#issuecomment-558335222
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> +            "systemd-analyze {} > {}/{} 2> {}/{}.err".format(
>+                " ".join(args), tgt_dir, name, tgt_dir, name
>+            )
>
>This seems to be overly generic. We only call it with one argument.

True, but cheap

>What about just executing `machine.succeed(…)` with a list of the "raw" commands:
>
>```
>machine.succeed(
>    "systemd-analyze blame > blame.txt",
>    "systemd-analyze critical-chain > critical-chain.txt",
>    "systemd-analyze dot > dependencies.dot",
>    "systemd-analyze plot > systemd-analyze.svg",
>)

Well, not exactly; stderr from `dot` subcommand is actually useful in some sense. And also I do want to put stuff into a subdirectory that I can later copy as a whole.
