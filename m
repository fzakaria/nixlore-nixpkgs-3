From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:15:32 +0000
Message-ID: <429780.rc2416763773@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.5aa5a7589799@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.5aa5a7589799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416763773
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009131532.esICc-P5aB3pPzXvw6vcaBdyB0fv0xgXkKAF0uSzOvU@z>

> diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorHash = "sha256-HYCr0tZebhBE7jTB/ec1JZr4dT1WUsCjpdXN97r1Jes=";
> +
> +  meta = {
> +    description = "web based dashboard for fail2ban";
> +    homepage = "https://github.com/webishdev/fail2ban-dashboard";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ matthiasbeyer ];

I think it's fair to assume linux is the only intended platform, considering the `--socket` default and binary distributions.

```suggestion
    maintainers = with lib.maintainers; [ matthiasbeyer ];
    platforms = lib.platforms.linux;
```
