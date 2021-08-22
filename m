From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 22 Aug 2021 16:49:41 +0000
Message-ID: <85039.rc693528264@nixpkgs.nixlore.dev>
In-Reply-To: <85039.patch.8463ac9bec0b@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.patch.8463ac9bec0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r693528264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vm-tools/default.nix b/pkgs/os-specific/linux/vm-tools/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +  makeFlags = [ "sbindir=${placeholder "out"}/bin" ];
> +
> +  preConfigure = "cd tools/vm";
> +
> +  meta = with lib; {
> +    inherit (linux.meta) license platforms;
> +    description = "set of virtual memory tools";

```suggestion
    description = "Set of virtual memory tools";
```
