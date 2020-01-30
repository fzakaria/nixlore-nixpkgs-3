From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix bracketed-paste-magic
Date: Thu, 30 Jan 2020 09:50:43 +0000
Message-ID: <78819.rc372850169@nixpkgs.nixlore.dev>
In-Reply-To: <78819.patch.8f5af404d26c@nixpkgs.nixlore.dev>
References: <78819@nixpkgs.nixlore.dev> <78819.patch.8f5af404d26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78819#discussion_r372850169
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation {
>      sha256 = "1s3yww0mzgvpc48kp0x868mm3gbna42sbgzya0nknj0x5hn2jq3j";
>    };
>  
> +  patches = [
> +    # Bracketed-paste-magic error in Putty due to empty $PASTED variable
> +    # http://www.zsh.org/mla/workers/2019/msg00808.html

If this patch is included in the next version of zsh, please append this to this comment.
