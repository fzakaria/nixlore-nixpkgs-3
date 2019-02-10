From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Sun, 10 Feb 2019 21:57:44 +0000
Message-ID: <55510.rc255358021@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r255358021
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
> @@ -1,101 +1,134 @@
> [...]
> +              $file =~ /([^\/]*)$/; my $fn = $1;
> +
> +              subtest "print $fn", sub {
> +
> +                  # Print the file on the client.
> +                  $client->succeed("lp $file");
> +                  $client->sleep(10);
> +                  $client->succeed("lpq") =~ /active.*root.*$fn/ or die;

Would the following work instead of this `sleep 10`?

```
$one->waitUntilSucceeds("lpq | grep -q -E '/active.*root.*$fn/'");
```
