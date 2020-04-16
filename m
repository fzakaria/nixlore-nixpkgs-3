From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 19:35:17 +0000
Message-ID: <85396.rc409801074@nixpkgs.nixlore.dev>
In-Reply-To: <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev> <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#discussion_r409801074
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  dontWrapGApps = true;
> +
> +  nativeBuildInputs = [ 
> +    dpkg
> +    wrapGAppsHook
> +    autoPatchelfHook

not really sure this is needed since you're creating a LD_LIBRARY_PATH for the program wrapper
```suggestion
```
