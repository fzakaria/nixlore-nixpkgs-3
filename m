From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add networkd notify
Date: Tue, 03 Jan 2017 01:06:05 +0000
Message-ID: <21593.rc94353302@nixpkgs.nixlore.dev>
In-Reply-To: <21593.patch.cb09e1849237@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev> <21593.patch.cb09e1849237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593#discussion_r94353302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/networdk-notify/default.nix b/pkgs/applications/misc/networdk-notify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ls
> +    cp networkd-notify $out/bin/
> +    chmod +x $out/bin/networkd-notify

```
install -m755 networkd-notify $out/bin/networkd-notify
```
