From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.mpris: 0.4 -> 0.5
Date: Tue, 05 May 2020 20:50:10 +0000
Message-ID: <86124.rc420397572@nixpkgs.nixlore.dev>
In-Reply-To: <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
References: <86124@nixpkgs.nixlore.dev> <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86124#discussion_r420397572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
> @@ -1,28 +1,42 @@
> [...]
>      rev = version;
> -    sha256 = "1fr3jvja8s2gdpx8qyk9r17977flms3qpm8zci62nd9r5wjdvr5i";
> +    sha256 = "07p6li5z38pkfd40029ag2jqx917vyl3ng5p2i4v5a0af14slcnk";
>    };
> +  # Enables to "make SCRIPTS_DIR=... install" https://github.com/hoyon/mpv-mpris/pull/38
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/hoyon/mpv-mpris/commit/5e00f275a666cc1aea1e93ae46f888293c6e502d.patch";

```suggestion
      url = "https://github.com/hoyon/mpv-mpris/commit/f1482350868bf20e4575f923943ec998469b255e.patch";
```
