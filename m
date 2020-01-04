From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.15.0 -> 2.19.0
Date: Sat, 04 Jan 2020 08:08:49 +0000
Message-ID: <75927.rc363022784@nixpkgs.nixlore.dev>
In-Reply-To: <75927.patch.7f3271a8164d@nixpkgs.nixlore.dev>
References: <75927@nixpkgs.nixlore.dev> <75927.patch.7f3271a8164d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75927#discussion_r363022784
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
> @@ -1,24 +1,25 @@
> [...]
> +
> +  buildFlagsArray = ''
> +    -ldflags=-X main.Version=${version}
> +  '';
> +
>    meta = with stdenv.lib; {
>      description = "CLI tool which enables you to login and retrieve AWS temporary credentials using a SAML IDP";
>      homepage    = https://github.com/Versent/saml2aws;

```suggestion
    homepage    = "https://github.com/Versent/saml2aws";
```
