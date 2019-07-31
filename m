From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: init at 0.9.2
Date: Wed, 31 Jul 2019 21:51:24 +0000
Message-ID: <65695.rc309447635@nixpkgs.nixlore.dev>
In-Reply-To: <65695.rc309444591@nixpkgs.nixlore.dev>
References: <65695@nixpkgs.nixlore.dev> <65695.rc309444591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65695#discussion_r309447635
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ripgrep-all/default.nix b/pkgs/tools/misc/ripgrep-all/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/rga \
> +      --prefix PATH ":" "${lib.makeBinPath [ ffmpeg pandoc poppler_utils ]}"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "rga: ripgrep, but also search in PDFs, E-Books, Office documents, zip, tar.gz, etc.";

Okay, I changed it to not have a trailing dot. But mind that `CONTRIBUTING.md` clearly states to *not have a period at the end*. That is not a period, that is a dot because *etc* is an abbreviation.
