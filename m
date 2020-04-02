From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Thu, 02 Apr 2020 14:07:11 +0000
Message-ID: <84008.rc402340848@nixpkgs.nixlore.dev>
In-Reply-To: <84008.rc402339822@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev> <84008.rc402339822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#discussion_r402340848
X-GitHub-Login: mredaelli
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

yeah I noticed right after pushing. Fixing it now
