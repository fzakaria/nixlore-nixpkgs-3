From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evelens: init at 1.5.5
Date: Sun, 13 Dec 2026 17:39:48 +0000
Message-ID: <601820.rc4905323028@nixpkgs.nixlore.dev>
In-Reply-To: <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
References: <601820@nixpkgs.nixlore.dev> <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601820#discussion_r4905323028
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213173948.R2LwcwonpyfTHnIn7j35Ma4EKEhr6LCE2p7qgHw-aaQ@z>

> diff --git a/pkgs/by-name/ev/evelens/package.nix b/pkgs/by-name/ev/evelens/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      categories = [ "Game" ];
> +      startupNotify = true;
> +    })
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/EveLens \
> +      --prefix PATH : ${lib.makeBinPath [ glib ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ glib ]} \
      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
```
For browser login
