From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Sat, 25 Feb 2017 22:58:54 +0000
Message-ID: <23188.rc103090750@nixpkgs.nixlore.dev>
In-Reply-To: <23188.patch.851422c9779d@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.patch.851422c9779d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103090750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/default.nix b/pkgs/applications/audio/yasr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "yasr-${version}";
> +  
> +  version = "0.6.9";
> +  
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/yasr/files/yasr/0.6.9/yasr-0.6.9.tar.gz";

Can be rewritten as:

```
url = "https://sourceforge.net/projects/yasr/files/yasr/${version}/yasr-${version}.tar.gz";
```
