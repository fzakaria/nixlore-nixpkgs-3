From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: init at 2.1
Date: Tue, 11 Dec 2018 22:49:58 +0000
Message-ID: <51887.rc240821827@nixpkgs.nixlore.dev>
In-Reply-To: <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
References: <51887@nixpkgs.nixlore.dev> <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51887#discussion_r240821827
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -505,6 +505,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      free = false;
>    };
>  
> +  nasa13 = spdx {
> +    spdxId = "NASA-1.3";
> +    fullName = "NASA Open Source Agreement 1.3";
> +  };

This should have `free = false`: 
https://www.gnu.org/licenses/license-list.html#NASA
