From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Sat, 06 Jul 2019 23:02:47 +0000
Message-ID: <63898.rc300844446@nixpkgs.nixlore.dev>
In-Reply-To: <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev> <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300844446
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/guardian-agent/default.nix b/pkgs/tools/networking/guardian-agent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "05269y944hcabn6dqa66387rdhx81vcqcyjv6m1hdbz5ba8j7mqn";
> +  };
> +
> +  goPackagePath = "github.com/StanfordSNR/guardian-agent";
> +
> +  goDeps = ./deps.nix;
> +
> +  nativeBuildInputs = [ openssh autossh x11_ssh_askpass ];

`autossh` doesn't seem to be needed for the build.

Instead it's a runtime dependency of this script
* https://github.com/StanfordSNR/guardian-agent/blob/bc8088c725391a62c25edb625ea5159474de2041/scripts/sga-guard.

Judging from how it works it would be best to make a wrapper script with `wrapProgram` that adds the appropriate
entries to `PATH`.

```nix
postFixup = ''
  wrapPrgoram $out/bin/sga-guard \
     --prefix PATH : "$out/bin" \
     --prefix PATH : "${autossh}/bin"
'';
```

##### [`wrapProgram` described](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L138)
