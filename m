From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaywardgreet: init at 26.10.0-beta.2
Date: Tue, 29 Dec 2026 14:42:14 +0000
Message-ID: <608922.rc5087115830@nixpkgs.nixlore.dev>
In-Reply-To: <608922.patch.8c44698ed4a5@nixpkgs.nixlore.dev>
References: <608922@nixpkgs.nixlore.dev> <608922.patch.8c44698ed4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608922#discussion_r5087115830
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229144214.xp4PggwdZY97juQOV6otngsNKIOIlFbPujlHnJDPVuw@z>

> diff --git a/pkgs/by-name/sw/swaywardgreet/package.nix b/pkgs/by-name/sw/swaywardgreet/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      "swaywardgreet-v(.*)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Wayland greetd greeter for the swayward-wm family";
> +    homepage = "https://github.com/swayward-wm/swaywardgreet";
> +    changelog = "https://github.com/swayward-wm/swaywardgreet/releases/tag/swaywardgreet-v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/swayward-wm/swaywardgreet/releases/tag/swaywardgreet-${finalAttrs.src.tag}";
```
same as in #608924
