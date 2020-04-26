From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Sun, 26 Apr 2020 22:22:14 +0000
Message-ID: <85982.rc415414570@nixpkgs.nixlore.dev>
In-Reply-To: <85982.rc415231752@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev> <85982.rc415231752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#discussion_r415414570
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +      nativeBuildInputs = [ bash makeWrapper ];
> +      # Make the dependencies available to the tests.
> +      buildInputs = dependencies;
> +
> +      # Patch shebangs now because our tests rely on them
> +      postPatch = ''
> +        patchShebangs --host bin/${name}

Looks like `patchShebangs` won't patch anything already pointing into the nix store. I guess I'm not sure the right solution here. I'll just leave it as it is for now since this means the installed output will be patched for the host. Alternatively we could install, then run check using the uninstalled bits, which will allow us to patch the install separately, but I think that's getting a bit complicated when I don't even know if check phases run when cross-compiling.
