From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 13:58:21 +0000
Message-ID: <607250.rc5109726473@nixpkgs.nixlore.dev>
In-Reply-To: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5109726473
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231135821.7rtNUlDv6Aqv_ta6hKHxSKbN6FI_aUn_U9lNlgsK_h8@z>

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +    install -Dm644 crates/app/assets/icons/app/mdm-symbolic.svg \
> +      $out/share/icons/hicolor/scalable/apps/misterdownloadmanager-symbolic.svg
> +
> +    wrapProgram $out/bin/misterdownloadmanager \
> +      --set MDM_PROGRAM $out/bin/misterdownloadmanager \
> +      --suffix PATH : ${lib.makeBinPath runtimeTools} \
> +      --suffix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
> +  '';

Could we install the native messaging manifests declaratively for Firefox and Chromium instead? See [KeePassXC's packaging](https://github.com/NixOS/nixpkgs/blob/7c2ec3fc1cf8dfb448e43b741dd8cfec308936c0/pkgs/by-name/ke/keepassxc/package.nix#L165-L172) for ref.
