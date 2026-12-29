From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaywardlock: init at 26.10.0-beta.4
Date: Tue, 29 Dec 2026 14:36:20 +0000
Message-ID: <608923.rc5087047519@nixpkgs.nixlore.dev>
In-Reply-To: <608923.patch.8d746a232bbe@nixpkgs.nixlore.dev>
References: <608923@nixpkgs.nixlore.dev> <608923.patch.8d746a232bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608923#discussion_r5087047519
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229143620.UFg-gqQkoOP_M8YXRCxyxBOdz0mgQXIedsclTya66BE@z>

> diff --git a/pkgs/by-name/sw/swaywardlock/package.nix b/pkgs/by-name/sw/swaywardlock/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +      "swaywardlock-v(.*)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Wayland screen locker for the swayward-wm family";
> +    homepage = "https://github.com/swayward-wm/swaywardlock";
> +    changelog = "https://github.com/swayward-wm/swaywardlock/releases/tag/swaywardlock-v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/swayward-wm/swaywardlock/releases/tag/swaywardlock-${finalAttrs.src.tag}";
``` same as in #608924
