From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ripcord: init at 0.4.18
Date: Sun, 13 Oct 2019 13:16:06 +0000
Message-ID: <71066.rc334277638@nixpkgs.nixlore.dev>
In-Reply-To: <71066.patch.9617cbdeb092@nixpkgs.nixlore.dev>
References: <71066@nixpkgs.nixlore.dev> <71066.patch.9617cbdeb092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71066#discussion_r334277638
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +let
> +  pname = "Ripcord";
> +  version = "0.4.18";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://cancel.fm/dl/${pname}-${version}-x86_64.AppImage";

```suggestion
    url = "https://cancel.fm/dl/${name}-x86_64.AppImage";
```
Since you've defined name anyway
