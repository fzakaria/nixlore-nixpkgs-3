From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.LeaderF: init at 2019-10-15
Date: Fri, 25 Oct 2019 21:01:48 +0000
Message-ID: <71972.rc339237916@nixpkgs.nixlore.dev>
In-Reply-To: <71972.patch.2a8da84aba8d@nixpkgs.nixlore.dev>
References: <71972@nixpkgs.nixlore.dev> <71972.patch.2a8da84aba8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71972#discussion_r339237916
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -213,6 +213,30 @@ self: super: {
>      meta.maintainers = with stdenv.lib.maintainers; [ minijackson ];
>    };
>  
> +  LeaderF = super.LeaderF.overrideAttrs(old: {
> +    buildInputs = [
> +      python3
> +      stdenv

stdenv shouldn't be necessary
```suggestion
      stdenv
```
