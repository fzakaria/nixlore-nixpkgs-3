From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 14:57:04 +0000
Message-ID: <429780.rc3959251932@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959251932
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908145704.lajw8yCxm0trzjurooAF0zliIDPywvL_IMeUjOAT9S8@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +    ];
> +
> +    systemd.services.fail2ban-dashboard = {
> +      description = "Web dashboard for fail2ban";
> +      requires = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "fail2ban.socket" ];
> +      requires = [ "fail2ban.socket" ];

I see my earlier suggestion lead to a duplicate key here.

```suggestion
      wantedBy = [ "multi-user.target" ];
      after = [ "fail2ban.socket" ];
      requires = [
        "network.target"
        "fail2ban.socket" 
      ];
```
