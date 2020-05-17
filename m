From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksuperkey: git-2015-07-21 -> 0.4
Date: Sun, 17 May 2020 00:54:56 +0000
Message-ID: <87995.rc426204741@nixpkgs.nixlore.dev>
In-Reply-To: <87995.patch.a57176cab471@nixpkgs.nixlore.dev>
References: <87995@nixpkgs.nixlore.dev> <87995.patch.a57176cab471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87995#discussion_r426204741
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/ksuperkey/default.nix b/pkgs/tools/X11/ksuperkey/default.nix
> @@ -1,27 +1,28 @@
> [...]
> +    rev = "v0.4";
> +    sha256 = "1dvgf356fihfav8pjzww1q6vgd96c5h18dh8vpv022g9iipiwq8a";
>    };
>  
>    preConfigure = ''
> -    makeFlags="$makeFlags PREFIX=$out"
> +    makeFlags="PREFIX=$out"
>    '';

I think you can replace this with:
```
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
