From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Fri, 27 Nov 2020 17:05:11 +0000
Message-ID: <82642.rc531702042@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r531702042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faustStk/default.nix b/pkgs/applications/audio/faustStk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = " included with faust compiled as jack standalone and lv2 instruments";
> +    homepage = https://ccrma.stanford.edu/~rmichon/faustSTK/;
> +    license = stdenv.lib.licenses.stk;
> +    maintainers = [ stdenv.lib.maintainers.magnetophon ];
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = " included with faust compiled as jack standalone and lv2 instruments";
    homepage = https://ccrma.stanford.edu/~rmichon/faustSTK/;
    license = licenses.stk;
    maintainers = with maintainers; [ magnetophon ];
  };
```
