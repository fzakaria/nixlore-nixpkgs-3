From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Must-Staple and extra flags
Date: Sat, 29 Feb 2020 16:43:25 +0000
Message-ID: <80900.rc386039807@nixpkgs.nixlore.dev>
In-Reply-To: <80900.rc386034103@nixpkgs.nixlore.dev>
References: <80900@nixpkgs.nixlore.dev> <80900.rc386034103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80900#discussion_r386039807
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -136,6 +136,25 @@ let
> [...]
> +
> +      ocspMustStaple = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Turns on the OCSP Must-Staple TLS extension.
> +          Make sure you know what you're doing! See:
> +          https://blog.apnic.net/2019/01/15/is-the-web-ready-for-ocsp-must-staple/

done, now it's unreadable in the text form instead :p

I would like to note that the equivalent AsciiDoc – corresponding to the exact same document tree and using the same document model – would be simply:

```asciidoc
* https://blog.apnic.net/2019/01/15/is-the-web-ready-for-ocsp-must-staple/
* https://blog.hboeck.de/archives/886-The-Problem-with-OCSP-Stapling-and-Must-Staple-and-why-Certificate-Revocation-is-still-broken.html
```

and register my confusion as to why we didn't switch to it long ago.
