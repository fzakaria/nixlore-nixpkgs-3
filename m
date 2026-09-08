From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 15:08:13 +0000
Message-ID: <429780.rc3959358353@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959358353
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908150813.CJ5Qw7DNlilJv03MWd1BaC6CqWoNRyZs3uhyBSY9RKw@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +        DynamicUser = true;
> +        User = "fail2ban-dashboard";
> +        SupplementaryGroups = [ "fail2ban" ];
> +
> +        UMask = "0077";
> +        CacheDirectory = "fail2ban-dashboard";
> +        CacheDirectoryMode = "0700";

```suggestion
        CacheDirectoryMode = "0700";
        RuntimeDirectory = "fail2ban-dashboard";
        RuntimeDirectoryMode = "0700";
        WorkingDirectory = "/run/fail2ban-dashboard";
```
