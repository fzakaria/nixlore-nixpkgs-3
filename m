From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.telega: Add server binary to the default search path
Date: Sat, 31 Aug 2019 16:05:43 +0000
Message-ID: <67833.c526842265@nixpkgs.nixlore.dev>
In-Reply-To: <67833@nixpkgs.nixlore.dev>
References: <67833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67833#issuecomment-526842265
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks flaky

I'm open to suggestions.

> emacsWithPackages should add "$out/bin" to your exec-path.

Actually, emacsWithPackages does not add it.

On Sat, Aug 31, 2019 at 08:53:25AM -0700, Matthew Bauer wrote:
> @matthewbauer commented on this pull request.
> 
> ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
> 
> In pkgs/applications/editors/emacs-modes/melpa-packages.nix:
> 
> > @@ -248,6 +248,11 @@ env NIXPKGS_ALLOW_BROKEN=1 nix-instantiate --show-trace ../../../../ -A emacsPac
> 
>            buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
> 
> +          postPatch = ''
> +            substituteInPlace telega-server.el \
> +              --replace "telega-directory exec-path" "\"$out/bin\" exec-path"
> 
> This looks flaky. emacsWithPackages should add "$out/bin" to your exec-path.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.*
> 

-- 
Mikhail Klementev,
https://dumpstack.io
