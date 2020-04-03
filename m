From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scmpuff: init at 0.3.0
Date: Fri, 03 Apr 2020 16:46:52 +0000
Message-ID: <84185.rc403139207@nixpkgs.nixlore.dev>
In-Reply-To: <84185.patch.9c2ffc58347d@nixpkgs.nixlore.dev>
References: <84185@nixpkgs.nixlore.dev> <84185.patch.9c2ffc58347d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84185#discussion_r403139207
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/scmpuff/default.nix b/pkgs/applications/version-management/git-and-tools/scmpuff/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Add numbered shortcuts to common git commands";
> +    homepage = "https://github.com/mroth/scmpuff";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cpcloud ];
> +    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;

`platforms = with platforms; [ linux darwin windows ];`?
