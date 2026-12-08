From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Tue, 08 Dec 2026 14:32:05 +0000
Message-ID: <599227.rc4842330071@nixpkgs.nixlore.dev>
In-Reply-To: <599227.patch.4e014ea69ddb@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev> <599227.patch.4e014ea69ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#discussion_r4842330071
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208143205.LN7tMfJqEJdcfo1fnMwIwKjeNlsr0j_SMqUG7dXfaXA@z>

> diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
> @@ -1,32 +1,276 @@
> [...]
> +  strictDeps = true;
> +
> +  # At the moment there is a hard requirement for the executable to be in the game directory, which breaks with the nix store.
> +  # Until this has changed upstream, patch out that requirement.
> +  postPatch = ''
> +    substituteInPlace launcher/launcher/launcher.cxx \
> +      --replace-fail 'path d (self_path ().parent_path ());' \
> +                     'path d (current_path ());'

Would this not be better served as a patch file rather than a post patch?
