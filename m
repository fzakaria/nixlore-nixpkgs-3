From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone-phaser: init at 0.1.2
Date: Sat, 16 Nov 2019 18:00:58 +0000
Message-ID: <72710.rc347101221@nixpkgs.nixlore.dev>
In-Reply-To: <72710.patch.19562e33bda9@nixpkgs.nixlore.dev>
References: <72710@nixpkgs.nixlore.dev> <72710.patch.19562e33bda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72710#discussion_r347101221
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stone-phaser/default.nix b/pkgs/applications/audio/stone-phaser/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    xorg.libX11 cairo lv2 libjack2 mesa
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
