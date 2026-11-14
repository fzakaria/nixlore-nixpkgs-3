From: "indium114" <indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Sat, 14 Nov 2026 21:07:21 +0000
Message-ID: <573087.rc4575651372@nixpkgs.nixlore.dev>
In-Reply-To: <573087.r5907159672@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev> <573087.r5907159672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#discussion_r4575651372
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114210721.KBeMpK0TKYq_npSmOkyqpCI3NZURJ3S6-dwG5leSwo4@z>

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    hash = "sha256-1tgo7mxHHz2J5BT3NCSKONZIhwg5ouyZbtv5vBkhRn8=";
> +  };
> +
> +  # the rust crates are compiled to wasm for the frontend,
> +  # sable-desktop reuses them for its native build
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-BAg6nljjuDaIAXhplI0vFBX1h4eJCR72vo0CIUlTeY8=";

```suggestion
    hash = "sha256-hhTjjNlAzGmniTa7r15LXaZicgKEEyLcuKkJlNsLCl0=";
```
