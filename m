From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Thu, 02 Apr 2020 14:05:44 +0000
Message-ID: <84008.rc402339822@nixpkgs.nixlore.dev>
In-Reply-To: <84008.patch.b6f6fd8d00cb@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev> <84008.patch.b6f6fd8d00cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#discussion_r402339822
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -42,20 +48,28 @@ stdenv.mkDerivation rec {
> [...]
>        --replace 'EMACS:-emacs' 'EMACS:-${emacs}/bin/emacs' \
>        --replace 'EMACSCLIENT:-emacsclient' 'EMACSCLIENT:-${emacs}/bin/emacsclient'
>    '';
>  
> -  configureFlags = [ "--zshcompletiondir=${placeholder "out"}/share/zsh/site-functions" ];
> +  configureFlags = [
> +    "--zshcompletiondir=${placeholder "out"}/share/zsh/site-functions"
> +    "--mandir=${placeholder "doc"}"

Maybe this should go to `man` output. Some people want to read the manpage without reading the developer documentation. Also the `man` output automatically picks up the right files without an need for having to specify its path in `configureFlags`.
