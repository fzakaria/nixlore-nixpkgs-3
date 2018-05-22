From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite{,-analyzer}: use the same src
Date: Tue, 22 May 2018 23:13:35 +0000
Message-ID: <40945.rc190081392@nixpkgs.nixlore.dev>
In-Reply-To: <40945.patch.567d195ec3ed@nixpkgs.nixlore.dev>
References: <40945@nixpkgs.nixlore.dev> <40945.patch.567d195ec3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40945#discussion_r190081392
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -1,29 +1,40 @@
> [...]
> -  buildInputs = [ zlib ] ++ optionals interactive [ readline ncurses ];
> +  nativeBuildInputs = [ tcl ];
> +  buildInputs = [ zlib ]
> +    ++ optionals interactive [ readline ncurses ];
>  
> -  configureFlags = [ "--enable-threadsafe" ] ++ optional interactive "--enable-readline";
> +  configureFlags = [
> +    "--disable-tcl"

Does this contradict ```nativeBuildInputs = [ tcl ];``` that you added just a few lines above?
