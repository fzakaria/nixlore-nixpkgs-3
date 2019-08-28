From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verifpal: init at 0.2
Date: Wed, 28 Aug 2019 20:19:28 +0000
Message-ID: <67607.rc318773209@nixpkgs.nixlore.dev>
In-Reply-To: <67607.rc318458430@nixpkgs.nixlore.dev>
References: <67607@nixpkgs.nixlore.dev> <67607.rc318458430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67607#discussion_r318773209
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "SymbolicSoft";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "08a0xvgg94k6vq91ylvgi97kpkjbw0rw172v2dzwl2rfpzkigk1r";
> +  };
> +
> +  postPatch = ''
> +    sed -e 's|/bin/echo|echo|g' -i Makefile

the Makefile has a lot of `@/bin/echo "Some message"` lines. This will be more resilient to change when upstream adds more directives. I will make it even more resilient like this:

```diff
-    sed -e 's|/bin/echo|echo|g' -i Makefile
+    sed -e 's|/bin/echo |echo |g' -i Makefile
```

patchShebangs only works on the first line of the scripts
