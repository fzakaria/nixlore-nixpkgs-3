From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Port tests to Python
Date: Tue, 05 Nov 2019 08:05:42 +0000
Message-ID: <72810.rc342423074@nixpkgs.nixlore.dev>
In-Reply-To: <72810.patch.daa97862b58c@nixpkgs.nixlore.dev>
References: <72810@nixpkgs.nixlore.dev> <72810.patch.daa97862b58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72810#discussion_r342423074
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tor.nix b/nixos/tests/tor.nix
> @@ -21,8 +21,11 @@ rec {
> [...]
>  
>    testScript = ''
> -    $client->waitForUnit("tor.service");
> -    $client->waitForOpenPort(9051);
> -    $client->succeed("echo GETINFO version | nc 127.0.0.1 9051") =~ /514 Authentication required./ or die;
> +    client.wait_for_unit("tor.service")
> +    client.wait_for_open_port(9051)
> +    if not "514 Authentication required." in client.succeed(

Can't we use assert here?
```py
assert "514 Authentication required." in client.succeed("echo GETINFO version | nc 127.0.0.1 9051")
```

and it should raise an `AssertionError`?
