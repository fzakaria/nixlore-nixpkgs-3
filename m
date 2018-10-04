From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: add plugins tests
Date: Thu, 04 Oct 2018 17:48:08 +0000
Message-ID: <47861.rc222766859@nixpkgs.nixlore.dev>
In-Reply-To: <47861.patch.bd0c87fd2b2a@nixpkgs.nixlore.dev>
References: <47861@nixpkgs.nixlore.dev> <47861.patch.bd0c87fd2b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47861#discussion_r222766859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -118,4 +120,23 @@ in rec {
>    });
>  
>    terraform_0_11-full = terraform_0_11.withPlugins lib.attrValues;
> +
> +  # Tests that the plugins are being used. Terraform looks at the specific
> +  # file pattern and if the plugin is not found it will try to download it
> +  # from the Internet. With sandboxing enable this test will fail if that is
> +  # the case.

```
export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
```

might also make it work without relying on the sandbox.
But maybe the current solution is already good enough.
