From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Mon, 05 Jul 2021 21:25:29 +0000
Message-ID: <74999.rc664131022@nixpkgs.nixlore.dev>
In-Reply-To: <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev> <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#discussion_r664131022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spim/default.nix b/pkgs/applications/virtualization/spim/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  postConfigure = ''
> +    substituteInPlace Makefile --replace '$(MOVE) help/qtspim.qhc help/qtspim.qhc;' ""
> +  '';
> +
> +  # Fix documentation path
> +  postPatch = ''
> +    substituteInPlace menu.cpp --replace "/usr/lib/qtspim/help/qtspim.qhc" "$out/share/qtspim/help/qtspim.qhc"
> +    substituteInPlace menu.cpp --replace "/usr/lib/qtspim/bin/assistant" "${qttools.dev}/bin/assistant"

```suggestion
    substituteInPlace menu.cpp \
      --replace "/usr/lib/qtspim/help/qtspim.qhc" "$out/share/qtspim/help/qtspim.qhc" \
      --replace "/usr/lib/qtspim/bin/assistant" "${qttools.dev}/bin/assistant"
```
