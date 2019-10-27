From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sun, 27 Oct 2019 13:11:09 +0000
Message-ID: <72038.rc339341994@nixpkgs.nixlore.dev>
In-Reply-To: <72038.patch.708def3c76c8@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev> <72038.patch.708def3c76c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#discussion_r339341994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/minc2-simple/default.nix b/pkgs/development/libraries/minc2-simple/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # tests don't actually run automatically, e.g., missing input files
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/vfonov/minc2-simple";
> +    description = "Simple interface to the libminc medical imaging library";
> +    maintainers = with maintainers; [ bcdarwin ];
> +    platforms = platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
