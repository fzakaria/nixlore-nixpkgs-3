From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos: port tests to python
Date: Sat, 23 Nov 2019 18:17:14 +0000
Message-ID: <73961.rc349883295@nixpkgs.nixlore.dev>
In-Reply-To: <73961.rc349871237@nixpkgs.nixlore.dev>
References: <73961@nixpkgs.nixlore.dev> <73961.rc349871237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73961#discussion_r349883295
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kerberos/heimdal.nix b/nixos/tests/kerberos/heimdal.nix
> @@ -23,31 +23,21 @@ import ../make-test.nix ({pkgs, ...}: {
> [...]
> -    $machine->succeed("kinit -kt alice.keytab alice");
> +    machine.succeed("kadmin -l add --password=admin_pw --use-defaults admin")
> +    machine.succeed("kadmin -l ext_keytab --keytab=admin.keytab admin")
> +    machine.succeed(
> +        "kadmin -p admin -K admin.keytab add --password=alice_pw --use-defaults alice"
> +    )
> +    machine.succeed("kadmin -l ext_keytab --keytab=alice.keytab alice")
> +    machine.succeed("kinit -kt alice.keytab alice")

I didn't know `machine.succeed` takes multiple arguments. Done.
