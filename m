From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Tue, 27 Mar 2018 20:26:15 +0000
Message-ID: <35587.rc177560745@nixpkgs.nixlore.dev>
In-Reply-To: <35587.rc177553720@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.rc177553720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r177560745
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -16,6 +16,9 @@ cargo
>  into the `environment.systemPackages` or bring them into
>  scope with `nix-shell -p rustc cargo`.
>  
> +> You may also want the following for building crates with C dependencies:
> +> `binutils gcc gnumake`

when I first started using NixOS I couldn't build hardly anything (edit: with C dependencies). Adding these to my `configuration.nix` allowed me to build things.

I'm not 100% sure `gnumake` is required but I included it anyway. Can totally remove.
