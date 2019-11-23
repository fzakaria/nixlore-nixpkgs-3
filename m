From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos: port tests to python
Date: Sat, 23 Nov 2019 19:49:24 +0000
Message-ID: <73961.rc349887204@nixpkgs.nixlore.dev>
In-Reply-To: <73961.rc349883317@nixpkgs.nixlore.dev>
References: <73961@nixpkgs.nixlore.dev> <73961.rc349883317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73961#discussion_r349887204
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kerberos/heimdal.nix b/nixos/tests/kerberos/heimdal.nix
> @@ -23,31 +23,20 @@ import ../make-test.nix ({pkgs, ...}: {
> [...]
> +        "systemctl restart kadmind.service kdc.service",
> +    )
>  
> -    $machine->succeed(
> -      "kadmin -l init --realm-max-ticket-life='8 day' \\
> -       --realm-max-renewable-life='10 day' FOO.BAR"
> -    );
> +    for unit in ["kadmind", "kdc", "kpasswdd"]:

Yes, but I feel like conceptually `List[str]` is more appropriate than `Tuple[str, str, str]` here.
