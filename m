From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: set luit path
Date: Wed, 16 Dec 2026 17:40:51 +0000
Message-ID: <601138.rc4950424539@nixpkgs.nixlore.dev>
In-Reply-To: <601138.patch.98c32dda54a1@nixpkgs.nixlore.dev>
References: <601138@nixpkgs.nixlore.dev> <601138.patch.98c32dda54a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601138#discussion_r4950424539
X-GitHub-Login: Yarny0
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

Not sure if that's enough. The file's existence means the shell inside the terminal is running, but does that also mean the window is shown and focused, so it receives Shift+Insert?

Suggestion: Start `xterm` with `-T sometitle` and then `.wait_for_window("sometitle")`, in addition to waiting for the file.  I haven't tested that suggestion, though.
