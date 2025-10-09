From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:22:21 +0000
Message-ID: <429780.rc2416783360@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.d1f62d9269d4@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.d1f62d9269d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416783360
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009132221.ZxZHQYxqzNaTIuyrA4nMwuAV7Ofq7x3hzX0P-P_molQ@z>

> diff --git a/nixos/tests/fail2ban-dashboard.nix b/nixos/tests/fail2ban-dashboard.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("fail2ban.service")
> +    machine.wait_for_unit("fail2ban-dashboard.service")
> +
> +    machine.succeed("curl localhost:5123")

```suggestion
    machine.succeed("curl --fail http://localhost:5123")
```
