From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Sun, 10 Feb 2019 21:59:37 +0000
Message-ID: <55510.rc255358099@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r255358099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
> @@ -1,101 +1,134 @@
> [...]
> +                  # Delete the job on the client.  It should disappear on the
> +                  # server as well.
> +                  $client->succeed("lprm");
> +                  $client->sleep(10);
> +                  $client->succeed("lpq -a") =~ /no entries/;
> +                  Machine::retry sub {
> +                    return 1 if $server->succeed("lpq -a") =~ /no entries/;
> +                  };

Also here:

```
$server->waitUntilSucceeds("lpq -a | grep -q -E 'no entries'");
```
