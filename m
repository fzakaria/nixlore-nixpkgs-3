From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Sat, 01 Feb 2020 22:17:51 +0000
Message-ID: <78556.rc373805520@nixpkgs.nixlore.dev>
In-Reply-To: <78556.patch.5ae9820ea4f9@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.patch.5ae9820ea4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r373805520
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
> @@ -29,54 +29,72 @@ let
> [...]
> +              return shlex.quote(fh.read())
> +
> +
> +      def make_test(description, cmd):
> +          with subtest(description):
> +              # prepare and start testReader
> +              machine.execute("rm -f ${readyFile} ${resultFile}")
> +              machine.succeed(

I have entirely no idea that that's doing.
