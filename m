From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Tue, 03 Sep 2019 03:21:59 +0000
Message-ID: <67836.rc320079290@nixpkgs.nixlore.dev>
In-Reply-To: <67836.patch.d977d48baf8c@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev> <67836.patch.d977d48baf8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#discussion_r320079290
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +      meta.description = "Create AMD firmware combination";
> +      installPhase = "install -Dm755 amdfwtool $out/bin/amdfwtool";
> +    };
> +    acpidump-all = generic {
> +      pname = "acpidump-all";
> +      path = "util/acpi";
> +      meta.description = "Walk through all ACPI tables with their addresses";
> +      buildInputs = [ makeWrapper ];

```suggestion
      nativeBuildInputs = [ makeWrapper ];
```
