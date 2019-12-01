From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ipv6: port to python
Date: Sun, 01 Dec 2019 09:58:29 +0000
Message-ID: <74758.rc352332892@nixpkgs.nixlore.dev>
In-Reply-To: <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
References: <74758@nixpkgs.nixlore.dev> <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74758#discussion_r352332892
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -35,51 +35,52 @@ import ./make-test.nix ({ pkgs, lib, ...} : {
> [...]
> -          return $ip;
> -      }
> +      def wait_for_address(machine, iface, scope):
> +          machine.wait_until_succeeds(
> +              f"[ `ip -o -6 addr show dev {iface} scope {scope} | grep -v tentative | wc -l` -ge 1 ]"
> +          )
> +          output = machine.succeed(f"ip -o -6 addr show dev {iface} scope {scope}")
> +          ip = re.split(r"[ /]+", output)[3]

wouldn't it be more direct and stable to match out the group of the subtext that looks like an ip (four numbers separated by dots)?
