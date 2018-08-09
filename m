From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: 4.3.89 -> 5.1.00
Date: Thu, 09 Aug 2018 17:42:44 +0000
Message-ID: <44821.rc209018953@nixpkgs.nixlore.dev>
In-Reply-To: <44821.patch.02fffd4007bc@nixpkgs.nixlore.dev>
References: <44821@nixpkgs.nixlore.dev> <44821.patch.02fffd4007bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44821#discussion_r209018953
X-GitHub-Login: xeji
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

Why is `stdenv.cc.cc` needed? The package seems to build without it.
