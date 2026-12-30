From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant -w from ldflags
Date: Wed, 30 Dec 2026 00:13:01 +0000
Message-ID: <601119.rc5092683521@nixpkgs.nixlore.dev>
In-Reply-To: <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev> <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119#discussion_r5092683521
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230001301._C6a7KmhpjYaSoD6HhuneFVL04t4t7AY_Wdfr48A9uo@z>

> diff --git a/pkgs/by-name/yu/yuhaiin/package.nix b/pkgs/by-name/yu/yuhaiin/package.nix
> @@ -26,9 +26,7 @@ buildGoModule (finalAttrs: {
>        module = "github.com/Asutorufa/yuhaiin/internal";
>      in
>      [
> -      "-s"
> -      "-w"
> -      # pkg/net/proxy/websocket/x uses //go:linkname to access net/http.putBufioWriter,
> +      "-s" # pkg/net/proxy/websocket/x uses //go:linkname to access net/http.putBufioWriter,

```suggestion
      "-s"
      # pkg/net/proxy/websocket/x uses //go:linkname to access net/http.putBufioWriter,
```
