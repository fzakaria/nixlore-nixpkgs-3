From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onesixtyone: init at unstable-2019-12-26
Date: Wed, 25 Mar 2020 14:52:12 +0000
Message-ID: <78609.rc397916904@nixpkgs.nixlore.dev>
In-Reply-To: <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
References: <78609@nixpkgs.nixlore.dev> <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78609#discussion_r397916904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onesixtyone/default.nix b/pkgs/tools/security/onesixtyone/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "trailofbits";
> +    repo = "onesixtyone";
> +    rev = "9ce1dcdad73d45c8694086a4f90d7713be1cbdd7";
> +    sha256 = "111nxn4pcbx6p9j8cjjxv1j1s7dgf7f4dix8acsmahwbpzinzkg3";
> +  };
> +
> +  buildPhase = ''
> +    ${stdenv.cc}/bin/cc -o onesixtyone onesixtyone.c

```suggestion
    $CC -o onesixtyone onesixtyone.c
```
