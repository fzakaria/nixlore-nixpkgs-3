From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: remove deprecated perl version, init python version at 2.14.1
Date: Wed, 15 Apr 2020 12:57:35 +0000
Message-ID: <85238.rc408820465@nixpkgs.nixlore.dev>
In-Reply-To: <85238.rc408590481@nixpkgs.nixlore.dev>
References: <85238@nixpkgs.nixlore.dev> <85238.rc408590481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85238#discussion_r408820465
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -1,42 +1,70 @@
> [...]
> +  ];
>  
> -  # Has no "doc" or "devdoc" outputs
> -  outputs = [ "out" ];
> +  postConfigure = ''
> +    python3 -m linodecli bake ${spec} --skip-config
> +    cp data-3 linodecli/
> +  '';

without it, the tool doesn't work, or at least there is no help/usage. I assume it is figuring out what queries are valid based on that Yaml file.
