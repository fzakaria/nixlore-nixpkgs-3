From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite{,-analyzer}: use the same src
Date: Wed, 23 May 2018 12:34:24 +0000
Message-ID: <40945.rc190227815@nixpkgs.nixlore.dev>
In-Reply-To: <40945.patch.567d195ec3ed@nixpkgs.nixlore.dev>
References: <40945@nixpkgs.nixlore.dev> <40945.patch.567d195ec3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40945#discussion_r190227815
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +  buildInputs = [ zlib ]
> +    ++ optionals interactive [ readline ncurses ];
>  
> -  configureFlags = [ "--enable-threadsafe" ] ++ optional interactive "--enable-readline";
> +  configureFlags = [
> +    "--disable-tcl"
> +    "--enable-threadsafe"
> +    (optional interactive "--enable-readline")

This produces nested lists like:
````
[ "--disable-tcl" "--enable-threadsafe" [] ]
````
or
````
[ "--disable-tcl" "--enable-threadsafe" ["--enable-readline"] ]
````

In the end when converted to shell environment variables the result is the same, but it's a bit confusing IMO.
