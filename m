From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: init at 0.9.2
Date: Thu, 01 Aug 2019 10:17:33 +0000
Message-ID: <65695.rc309625577@nixpkgs.nixlore.dev>
In-Reply-To: <65695@nixpkgs.nixlore.dev>
References: <65695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65695#discussion_r309625577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ripgrep-all/default.nix b/pkgs/tools/misc/ripgrep-all/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  cargoSha256 = "0xwsx0x9n766bxamhnpzibrnvnqsxz3wh1f0rj29kbl32xl8yyfg";
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/rga \
> +      --prefix PATH ":" "${lib.makeBinPath [ ffmpeg pandoc poppler_utils ]}"

Should be ripgrep itself also in the PATH?

```console
$ rga test
Error: Could not find executable "rg". Please make sure you have ripgrep installed.
```
