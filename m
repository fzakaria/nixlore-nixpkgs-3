From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sndpeek: init at 1.4
Date: Sun, 29 Sep 2019 10:13:52 +0000
Message-ID: <69833.rc329347581@nixpkgs.nixlore.dev>
In-Reply-To: <69833.patch.3215d9389f6a@nixpkgs.nixlore.dev>
References: <69833@nixpkgs.nixlore.dev> <69833.patch.3215d9389f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69833#discussion_r329347581
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sndpeek/default.nix b/pkgs/applications/audio/sndpeek/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, libXext, libXi }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sndpeek";
> +  version = "1.4";
> +
> +  src = fetchurl {
> +    url = "https://soundlab.cs.princeton.edu/software/sndpeek/files/sndpeek-1.4.tgz";

```suggestion
    url = "https://soundlab.cs.princeton.edu/software/sndpeek/files/sndpeek-${version}.tgz";
```
