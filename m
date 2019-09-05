From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litmus: init at 0.13
Date: Thu, 05 Sep 2019 03:35:01 +0000
Message-ID: <68118.rc321061906@nixpkgs.nixlore.dev>
In-Reply-To: <68118.patch.9bd1ad095ecc@nixpkgs.nixlore.dev>
References: <68118@nixpkgs.nixlore.dev> <68118.patch.9bd1ad095ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68118#discussion_r321061906
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/litmus/default.nix b/pkgs/tools/networking/litmus/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "WebDAV server protocol compliance test suite";
> +    long_description = ''
> +      litmus is a WebDAV server test suite, which aims to test whether a server
> +      is compliant with the WebDAV protocol as specified in RFC2518.
> +    '';
> +    homepage = "http://webdav.org/neon/litmus/";
> +    license = [ lib.licenses.gpl2 lib.licenses.lgpl2 ];

personal preference
```suggestion
    license = with licenses; [ gpl2 lgpl2 ];
```
