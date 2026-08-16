From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 21:21:42 +0000
Message-ID: <553364.rc3792847381@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3792847381
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816212142.In6aoNDWAtZYOmgZV0v93-AMQNcZ3dNWAFjwx3NdtB8@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +564,100 @@ rec {
>    */
>    getFiles = catAttrs "file";
>  
> +  # Internal helper to transform a raw option set into a documentation attribute set.

I think this one is ok to be public. Just needs docs. We're currently still inconsistent about where module system docs go, but considering the function above, let's just make it a `/** */` doc, which what we want eventually anyway.
