From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Improve meta.position accuracy
Date: Fri, 11 Dec 2026 16:12:40 +0000
Message-ID: <594068.rc4890419344@nixpkgs.nixlore.dev>
In-Reply-To: <594068.rc4727231599@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.rc4727231599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4890419344
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211161240.ZkSuNl4xgNmU0KuRjdp9b9tkIiq0z24HyFsur13aSfU@z>

> diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
> @@ -23,9 +23,11 @@
>        ...
>      }@attrs:
>      let
> +      pos = builtins.unsafeGetAttrPos "src" attrs;
>        drv = stdenv.mkDerivation (
>          attrs
>          // {
> +          inherit pos;

There isn't anything right now, but what if someone in the future sets it? I would like to save someone hours of debugging with a one-line change

```suggestion
          pos = attrs.pos or pos;
```
