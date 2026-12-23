From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: wait for the TAP device of each VLAN
Date: Wed, 23 Dec 2026 14:48:57 +0000
Message-ID: <595205.rc5034167827@nixpkgs.nixlore.dev>
In-Reply-To: <595205.patch.0ce09eb0bc05@nixpkgs.nixlore.dev>
References: <595205@nixpkgs.nixlore.dev> <595205.patch.0ce09eb0bc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595205#discussion_r5034167827
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/tests/test_vlan.py b/nixos/lib/test-driver/src/tests/test_vlan.py
> @@ -0,0 +1,57 @@
> [...]
> +def write_script(script: Path, body: str) -> None:
> +    script.write_text(f"#!/bin/sh\n{body}\n")
> +    script.chmod(script.stat().st_mode | stat.S_IXUSR)
> +
> +
> +def test_waits_for_tap(tmp_path: Path, fake_plug: tuple[Path, Path]) -> None:
> +    script, marker = fake_plug
> +    write_script(script, f"sleep 0.5; touch {marker}; exec sleep 60")

Not sure I understand the purpose of the `sleep 0.5` here.

Also, while very unlikely, I think it's always kinda smelly if you have some timing dependency, even if it's a unit-test. Anything preventing us from having `exec sleep infinity` here? The process is stoped as part of cleaning up anyways.
