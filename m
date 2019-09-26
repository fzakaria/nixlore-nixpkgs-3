From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Thu, 26 Sep 2019 22:01:23 +0000
Message-ID: <69576.rc328845233@nixpkgs.nixlore.dev>
In-Reply-To: <69576.rc328839187@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev> <69576.rc328839187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#discussion_r328845233
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -133,6 +133,9 @@ stdenv.mkDerivation {
>      find $out/share/man \( -name eVim.1 -or -name xxd.1 \) -delete
>    '';
>  
> +  # We rely on the user's Xcode install to build
> +  __noChroot = true;

Just saw your update. I don't know how `sandboxProfile` works; does it require additional settings to enable its use like `__impureHostDeps` does?

Anyway, the commentary about `xcode-select` still holds, as does the questions of whether Xcode relies on other system-provided stuff. That said, if `sandboxProfile` can be used without settings changes, that at least makes doing the exploration of what's required a little more compelling. Though I'm still assuming ofBorg's builders don't have Xcode installed.

I wonder if I could do a sandbox profile that allows all filesystem access but still rejects network access? That would be better than nothing.
