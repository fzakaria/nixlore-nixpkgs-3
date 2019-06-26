From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 21:09:14 +0000
Message-ID: <63821.rc297867843@nixpkgs.nixlore.dev>
In-Reply-To: <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297867843
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  postFixup = ''
> +    wrapPythonPrograms
> +  '';
> +
> +  hardeningEnable = [ "pie" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.ntpsec.org/;

```suggestion
    homepage = "https://www.ntpsec.org/";
```

We're probably going to deprecate unquoted strings soon, once RFC 45 is approved.
