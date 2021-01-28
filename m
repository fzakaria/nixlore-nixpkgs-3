From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hledger-web service/ module
Date: Thu, 28 Jan 2021 10:49:29 +0000
Message-ID: <78096.rc565996095@nixpkgs.nixlore.dev>
In-Reply-To: <78096.patch.f56089ded5e3@nixpkgs.nixlore.dev>
References: <78096@nixpkgs.nixlore.dev> <78096.patch.f56089ded5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78096#discussion_r565996095
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -0,0 +1,77 @@
> [...]
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.hledger-web}/bin/hledger-web \
> +          --host=${cfg.host} \
> +          --port=${toString cfg.port} \
> +          --file=${cfg.journalFile}  \
> +          --capabilities=${cfg.capabilities} \

this breaks if `cfg.capabilities = "foo, bar, baz"` with spaces inbetween. how about this change?
```suggestion
          "--capabilities=${cfg.capabilities}" \
```
