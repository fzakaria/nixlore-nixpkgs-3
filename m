From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Mon, 25 Nov 2019 19:27:25 +0000
Message-ID: <74066.rc350377820@nixpkgs.nixlore.dev>
In-Reply-To: <74066.rc350377154@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev> <74066.rc350377154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r350377820
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-analyze.nix b/nixos/tests/systemd-analyze.nix
> @@ -0,0 +1,41 @@
> [...]
> +      sound.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +
> +    with subtest("Prepare output dir"):
> +        machine.succeed("mkdir systemd-analyze")

This would be a change in #74077 of course, I can just better explain it with the example here.
