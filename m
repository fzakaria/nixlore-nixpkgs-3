From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: 4.3.89 -> 5.1.00
Date: Thu, 09 Aug 2018 17:51:27 +0000
Message-ID: <44821.rc209021813@nixpkgs.nixlore.dev>
In-Reply-To: <44821.rc209018953@nixpkgs.nixlore.dev>
References: <44821@nixpkgs.nixlore.dev> <44821.rc209018953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44821#discussion_r209021813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
> @@ -1,32 +1,32 @@
> [...]
> -    sha256 = "0k5bzlhqglskiiq86nmy18mnh5bf2w3mr9cq3pibrwn5pisxnxxc";
> +    sha256 = "1s2zhx9xr1ny5s8hmlb99v3z1v26vmx87iixk8cdgndz046p9bg9";
>    };
>  
>    nativeBuildInputs = [ autoPatchelfHook ];
>  
> -  buildInputs = [ sane-backends qtbase qtsvg ];
> +  buildInputs = [ nss qtbase qtsvg sane-backends stdenv.cc.cc ];

with `nss` not yet inside `buildInputs`, `autoPatchelfHook` complained first about not being able to find `libstdc++.so.6` - that's why I added it.
Seems like this gets pulled in via `nss` too  - not sure if we still want to specify it explicitly…
