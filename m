From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsduck: init at 3.19-1520
Date: Fri, 27 Nov 2020 17:54:38 +0000
Message-ID: <78131.rc531717618@nixpkgs.nixlore.dev>
In-Reply-To: <78131.patch.adf495a03b26@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev> <78131.patch.adf495a03b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131#discussion_r531717618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dtapi/default.nix b/pkgs/development/libraries/dtapi/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    substituteInPlace DTAPI/Include/DTAPI.h --replace /usr/include/ ""
> +  '';
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp License $out
> +    cd DTAPI
> +    cp -r Include/ Lib/ $out

```suggestion
    cp -r DTAPI/Include/ DTAPI/Lib/ $out
```
