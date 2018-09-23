From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix rmilter socket path, add deprecation notice
Date: Sun, 23 Sep 2018 15:53:18 +0000
Message-ID: <47180.c423826249@nixpkgs.nixlore.dev>
In-Reply-To: <47180@nixpkgs.nixlore.dev>
References: <47180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47180#issuecomment-423826249
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Sep 23, 2018 at 06:43:43AM -0700, Jörg Thalheim wrote:

> > @@ -193,6 +193,9 @@ in
>    config = mkMerge [
>  
>      (mkIf cfg.enable {
> +      warnings = [
> +        ''`config.serivces.rmilter' is deprecated, `rmilter' deprecated and unsupported by upstream, and would be removed from next releases ''
> 
> `config.services.rmilter` and `will be removed`.
> 

@Mic92 thank you. Fixed, and added suggestion to use rspamd builtin
milter as well.
