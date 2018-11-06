From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura-pdf-mupdf: 0.3.3 -> 0.3.4
Date: Tue, 06 Nov 2018 22:29:32 +0000
Message-ID: <49823.rc231318228@nixpkgs.nixlore.dev>
In-Reply-To: <49823.patch.7a64e8dd41c5@nixpkgs.nixlore.dev>
References: <49823@nixpkgs.nixlore.dev> <49823.patch.7a64e8dd41c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49823#discussion_r231318228
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
> @@ -1,13 +1,20 @@
> [...]
> +  # src = fetchurl {
> +  #   url = "https://pwmt.org/projects/zathura-pdf-mupdf/download/${name}.tar.xz";
> +  #   sha256 = "1zbaqimav4wfgimpy3nfzl10qj7vyv23rdy2z5z7z93jwbp2rc2j";
> +  # };
> +  src = fetchFromGitHub {
> +    owner = "pwmt";
> +    repo = "zathura-pdf-mupdf";
> +    rev = "0.3.4";

Why not:

```suggestion
    rev = version;
```
