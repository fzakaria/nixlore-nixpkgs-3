From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Sun, 22 Dec 2019 20:58:11 +0000
Message-ID: <76063.rc360728295@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.dc322c19c18f@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.dc322c19c18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360728295
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xidlehook.nix b/nixos/tests/xidlehook.nix
> @@ -0,0 +1,24 @@
> [...]
> +    services.xserver.xidlehook.time = 1;
> +  };
> +
> +  testScript = ''
> +    machine.start()
> +    machine.wait_for_x()
> +    machine.fail("pgrep xlock")
> +    machine.sleep(120)

is it possible to reduce this time? (just to be sure Hydra won't timeout on this test  in future)
