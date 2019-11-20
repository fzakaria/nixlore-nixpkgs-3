From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: Don't build elogind on non-Linux.
Date: Wed, 20 Nov 2019 22:08:08 +0000
Message-ID: <73837.rc348770753@nixpkgs.nixlore.dev>
In-Reply-To: <73837.patch.504199e48ade@nixpkgs.nixlore.dev>
References: <73837@nixpkgs.nixlore.dev> <73837.patch.504199e48ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73837#discussion_r348770753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -55,7 +55,8 @@ stdenv.mkDerivation rec {
>      ++ [ libxslt docbook_xsl docbook_xml_dtd_412 ]; # man pages
>    buildInputs =
>      [ expat pam spidermonkey_60 ]
> -    ++ (if useSystemd then [systemd] else [elogind])
> +    # On Linux, fall back to elogind when systemd support is of.
> +    ++ (if useSystemd then [systemd] else stdenv.lib.optional stdenv.isLinux [elogind])

```suggestion
    ++ (if useSystemd then [systemd] else stdenv.lib.optional stdenv.isLinux elogind)
```
