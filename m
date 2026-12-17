From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: set luit path
Date: Thu, 17 Dec 2026 00:30:25 +0000
Message-ID: <601138.rc4955367201@nixpkgs.nixlore.dev>
In-Reply-To: <601138.rc4950424539@nixpkgs.nixlore.dev>
References: <601138@nixpkgs.nixlore.dev> <601138.rc4950424539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601138#discussion_r4955367201
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xterm.nix b/nixos/tests/xterm.nix
> @@ -5,15 +5,31 @@
> [...]
> -    machine.screenshot("window")
> +
> +    with subtest("Paste UTF-8 text into an ISO-8859-5 application"):
> +        machine.succeed(
> +            "DISPLAY=:0 xterm -en ISO-8859-5 "
> +            "-e sh -c 'head -n 1 > /tmp/paste' >&2 &"
> +        )
> +        machine.wait_for_file("/tmp/paste")

Good point, I can add wait_for_window() here.

---

...Your comment made me wonder!

I took a closer look and there's a bit more to it. wait_for_window() currently just checks window titles in `xwininfo -root -tree`, so it can return before the window is even mapped, let alone focused.

I managed to reproduce this pretty reliably under CPU load with IceWM. Open a second xterm, wait_for_window(), send Enter, and the first xterm receives it. I wonder if [1335393938c8](https://github.com/NixOS/nixpkgs/commit/1335393938c8662a91de50cd6526a2196a608732) made this easier to hit.

I tried making wait_for_window() check for IsViewable Xprop too, which _seems_ to help. But this still doesn't guarantee focus. Plus there are some legit test scenarios where unmapped windows are actually expected.

Not sure how to proceed here. Maybe an opt-in argument to wait_for_window()? Or a separate helper for "waiting for window focus"? @NixOS/test-driver @KiaraGrouwstra thoughts?
