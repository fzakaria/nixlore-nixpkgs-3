From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Fri, 25 Dec 2026 17:26:36 +0000
Message-ID: <570118.rc5056284964@nixpkgs.nixlore.dev>
In-Reply-To: <570118.patch.07d11dc0fbc5@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev> <570118.patch.07d11dc0fbc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#discussion_r5056284964
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225172636.sZMmUtaa2fbdNC5W602viG4_JbVdMvGklDx__2vGet0@z>

> diff --git a/pkgs/by-name/st/strata/package.nix b/pkgs/by-name/st/strata/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    install -Dm644 data/icons/scalable/apps/io.github.lgse.Strata.svg \
> +      "$out/share/icons/hicolor/scalable/apps/io.github.lgse.Strata.svg"
> +
> +    # FileManager1 is a shared bus name: retain an opt-in template only.
> +    install -Dm644 data/io.github.lgse.Strata.FileManager1.service \
> +      "$out/share/strata/io.github.lgse.Strata.FileManager1.service"
> +    substituteInPlace "$out/share/strata/io.github.lgse.Strata.FileManager1.service" \
> +      --replace-fail /usr/bin/strata "$out/bin/strata"

same here
