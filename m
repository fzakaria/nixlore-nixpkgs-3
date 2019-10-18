From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: handle multiple XDG_CONFIG_DIRS elements correctly
Date: Fri, 18 Oct 2019 19:42:44 +0000
Message-ID: <71339.rc336648635@nixpkgs.nixlore.dev>
In-Reply-To: <71339.patch.e674377177de@nixpkgs.nixlore.dev>
References: <71339@nixpkgs.nixlore.dev> <71339.patch.e674377177de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71339#discussion_r336648635
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/blocks.nix b/pkgs/applications/window-managers/i3/blocks.nix
> @@ -13,6 +13,14 @@ stdenv.mkDerivation {
>      sha256 = "1fx4230lmqa5rpzph68dwnpcjfaaqv5gfkradcr85hd1z8d1qp1b";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # XDG_CONFIG_DIRS can contain multiple elements separated by colons, which should be searched in order.
    (fetchpatch {
```

so I can know clearly from looking at the nix expression why we have this patch in the future, or for the maintainiers.
