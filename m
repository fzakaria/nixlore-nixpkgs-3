From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Sun, 10 Feb 2019 21:58:38 +0000
Message-ID: <55510.rc255358057@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r255358057
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
> @@ -1,101 +1,134 @@
> [...]
> +
> +                  # Ensure that a raw PCL file appeared in the server's queue
> +                  # (showing that the right filters have been applied).  Of
> +                  # course, since there is no actual USB printer attached, the
> +                  # file will stay in the queue forever.
> +                  $server->waitForFile("/var/spool/cups/d*-001");
> +                  $server->sleep(10);
> +                  $server->succeed("lpq -a") =~ /$fn/ or die;

maybe?

```
$server->waitUntilSucceeds("lpq -a | grep -q -E '$fn'");
```
