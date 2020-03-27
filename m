From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/testing: test-driver for mypy 0.770
Date: Fri, 27 Mar 2020 07:36:15 +0000
Message-ID: <83471.rc399080506@nixpkgs.nixlore.dev>
In-Reply-To: <83471.patch.babd58e11c10@nixpkgs.nixlore.dev>
References: <83471@nixpkgs.nixlore.dev> <83471.patch.babd58e11c10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83471#discussion_r399080506
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -115,7 +117,8 @@ def create_vlan(vlan_nr: str) -> Tuple[str, str, "subprocess.Popen[bytes]", Any]
>      fd.write("version\n")
>      # TODO: perl version checks if this can be read from
>      # an if not, dies. we could hang here forever. Fix it.
> -    vde_process.stdout.readline()
> +    if vde_process.stdout:

we really want to die if this is `None`, so an assertion would not hurt.
