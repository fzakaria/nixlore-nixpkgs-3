From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: init at 0.4
Date: Fri, 24 Jan 2020 21:06:55 +0000
Message-ID: <78226.rc370842185@nixpkgs.nixlore.dev>
In-Reply-To: <78226.patch.acc89e85818e@nixpkgs.nixlore.dev>
References: <78226@nixpkgs.nixlore.dev> <78226.patch.acc89e85818e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78226#discussion_r370842185
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    prompt_toolkit
> +  ] ++ lib.optional enableDbusUi [
> +      dbus-python
> +      notify2
> +      pygobject3
> +      pydbus
> +  ];
> +

This may fix darwin build, please try it.
```suggestion

  __darwinAllowLocalNetworking =true;
  
```
