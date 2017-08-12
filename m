From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: init at 1.10.2
Date: Sat, 12 Aug 2017 07:10:59 +0000
Message-ID: <28177.rc132811434@nixpkgs.nixlore.dev>
In-Reply-To: <28177.patch.2a9cb9d36db1@nixpkgs.nixlore.dev>
References: <28177@nixpkgs.nixlore.dev> <28177.patch.2a9cb9d36db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28177#discussion_r132811434
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode-with-extensions/default.nix b/pkgs/applications/editors/vscode-with-extensions/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      ~~~
> +      vscode-with-extensions.override {
> +        vsixExtensions = {
> +          "nix" = {
> +            publisher = "bbenoist";
> +            version = "1.0.1";
> +            sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
> +          };

I would create a new namespace like: `vscode-extensions` similar to `./pkgs/misc/vim-plugins/default.nix`,
so the user only has to pass a list:

```
vscode-with-extensions.override {
  vsixExtensions = with vscode-extensions; [ nix ];
}
```

This also simplify updates. Then I would also create an abstraction similar to `buildVimPluginFrom2Nix` for the following reason: 
I suppose that some plugins require patching to find the right external tools / libraries.
