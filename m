From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4b-tool: init at 0.4.2
Date: Tue, 01 Dec 2020 00:09:32 +0000
Message-ID: <87957.rc532986122@nixpkgs.nixlore.dev>
In-Reply-To: <87957.patch.05714b0165d9@nixpkgs.nixlore.dev>
References: <87957@nixpkgs.nixlore.dev> <87957.patch.05714b0165d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87957#discussion_r532986122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/m4b-tool/default.nix b/pkgs/tools/audio/m4b-tool/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    makeWrapper ${php}/bin/php $out/bin/m4b-tool \
> +    --add-flags "$out/libexec/m4b-tool/m4b-tool.phar" \
> +    --set PATH "${fdk-aac-encoder}/bin/:$PATH"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "A command line utility to merge, split and chapterize audiobook files such as mp3, ogg, flac, m4a or m4b";

```suggestion
    description = "A command line utility to merge, split and chapterize audiobook files such as mp3, ogg, flac, m4a or m4b";
```
