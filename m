From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 31 Jul 2018 18:46:37 +0000
Message-ID: <43833.rc206642198@nixpkgs.nixlore.dev>
In-Reply-To: <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r206642198
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -5,10 +5,21 @@
> [...]
> +
> +# Run patch shebangs on a directory. The optional second argument is
> +# the name of the variable to use to look up commands in shebang. The
> +# second argument should be HOST_PATH for scripts that will be run at
> +# runtime, and PATH for scripts that will be run at build-time.
> +
> +# For example,
> +# $ patchShebangs /nix/store/...-hello-1.0/bin HOST_PATH

IMO the interface should resemble more like normal commands (just like `substitute` does). That is, one of:

````
patchShebangs /foo/bar/baz
patchShebangs --host /foo/bar/baz
patchShebangs --build /foo/bar/baz
````

(or `--native'`, `--cross` sounds just as fine)
