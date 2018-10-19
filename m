From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs.extend for adding overlays
Date: Fri, 19 Oct 2018 08:29:48 +0000
Message-ID: <47430.c431286772@nixpkgs.nixlore.dev>
In-Reply-To: <47430@nixpkgs.nixlore.dev>
References: <47430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47430#issuecomment-431286772
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 no problem, thanks for reviewing :)

> Can we do like
> 
> ```nix
> stage-fixpoint // {
>   extend = ...;
>   appendOverlays = ...;
> }
> ```
> 
> so packages in nixpkgs cannot refer to this?

I recognize your concern about this feature. However, doing this would make `pkgs.extend` harder to use. For example, `pkgs.pkgs.extend` will not exist, breaking the `pkgs` passed by `callPackage`. It will also break `(pkgs.extend f).extend g`, and it will break my motivating use case, which is a test *in* Nixpkgs that checks whether `pkgs` is passed around properly.

Besides, if `pkgs.extend` doesn't 'just work', it could steer users to solutions that are worse, like calling Nixpkgs again but forgetting to set the `system` or `config` argument.

If it really is a problem, I suggest disabling it for Hydra only. You can use `extend` to kill itself:

    nix-repl> (pkgs.extend (self: super: { extend = abort "Don't use pkgs.extend inside Nixpkgs"; })).extend
    error: evaluation aborted with the following error message: 'Don't use pkgs.extend inside Nixpkgs'

However, I do not recommend disabling it.

> Only other concern is for cross compilation, this cannot be used to change build tools, but maybe that's a feature not a bug :).

Then isn't that a general characteristic of overlays?
