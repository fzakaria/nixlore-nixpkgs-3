From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant -w from ldflags
Date: Wed, 30 Dec 2026 00:11:06 +0000
Message-ID: <601119.rc5092670459@nixpkgs.nixlore.dev>
In-Reply-To: <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev> <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119#discussion_r5092670459
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230001106.FzxXpKyNqlU6fLMeX-0C-V7PFr7P5on-Nu3LkgwhS9U@z>

> diff --git a/pkgs/by-name/k8/k8s-manifest-sigstore/package.nix b/pkgs/by-name/k8/k8s-manifest-sigstore/package.nix
> @@ -31,9 +31,7 @@ buildGoModule (finalAttrs: {
>        prefix = "github.com/sigstore/k8s-manifest-sigstore/pkg/util";
>      in
>      [
> -      "-s"
> -      "-w"
> -      # https://github.com/sigstore/k8s-manifest-sigstore/blob/e740581a4652dd44eb65495ed071fd0258dcbeb4/Makefile#L22
> +      "-s" # https://github.com/sigstore/k8s-manifest-sigstore/blob/e740581a4652dd44eb65495ed071fd0258dcbeb4/Makefile#L22

```suggestion
      "-s"
      # https://github.com/sigstore/k8s-manifest-sigstore/blob/e740581a4652dd44eb65495ed071fd0258dcbeb4/Makefile#L22
```
