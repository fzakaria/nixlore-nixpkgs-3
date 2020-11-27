From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Fri, 27 Nov 2020 17:04:00 +0000
Message-ID: <82642.rc531701578@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.d31157561948@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.d31157561948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r531701578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faustPhysicalModeling/default.nix b/pkgs/applications/audio/faustPhysicalModeling/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "The physical models included with faust compiled as jack standalone and lv2 instruments";
> +    homepage = https://github.com/grame-cncm/faust/tree/master-dev/examples/physicalModeling;
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = [ stdenv.lib.maintainers.magnetophon ];
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "The physical models included with faust compiled as jack standalone and lv2 instruments";
    homepage = https://github.com/grame-cncm/faust/tree/master-dev/examples/physicalModeling;
    license = licenses.mit;
    maintainers = with maintainers; [ magnetophon ];
  };
```
