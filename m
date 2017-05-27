From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmi: init at 3e4114
Date: Sat, 27 May 2017 17:58:30 +0000
Message-ID: <26162.rc118825685@nixpkgs.nixlore.dev>
In-Reply-To: <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
References: <26162@nixpkgs.nixlore.dev> <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26162#discussion_r118825685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "libvmi";
> +    repo = "libvmi";
> +    sha256 = "0vbmrj0ij19i55afkqj64q7sgh0scpwk3c99qx6p6gn1qcy2wdss";
> +  };
> +
> +  buildInputs = [ glib xen which yacc bison flex libtool autoconf automake pkgconfig libvirt ];

```diff
- buildInputs = [ glib xen which yacc bison flex libtool autoconf automake pkgconfig libvirt ]; 
+ buildInputs = [ glib xen which libvirt ]; # probably which too.
+ nativeBuildInputs = [ yacc bison flex libtool autoconf automake pkgconfig ]; 
```
