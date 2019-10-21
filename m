From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Mon, 21 Oct 2019 00:21:46 +0000
Message-ID: <60182.rc336807761@nixpkgs.nixlore.dev>
In-Reply-To: <60182.r304290412@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.r304290412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r336807761
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip/default.nix b/pkgs/tools/text/grip/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sed -i -e 's/"CUSTOM-BUILD"/${version}/' src/general/config.h
> +  '';
> +
> +  meta = {
> +    description = "Fast, indexed regexp search over large file trees";
> +    homepage = https://github.com/sc0ty/grip;
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.windows;

```suggestion
    platforms = platforms.linux ++ platforms.windows;
```
