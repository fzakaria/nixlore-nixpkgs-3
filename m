From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keepassxc: 2.3.4 -> 2.4.0
Date: Thu, 11 Apr 2019 07:04:57 +0000
Message-ID: <59296.rc274283911@nixpkgs.nixlore.dev>
In-Reply-To: <59296.patch.77ce9098c0ca@nixpkgs.nixlore.dev>
References: <59296@nixpkgs.nixlore.dev> <59296.patch.77ce9098c0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59296#discussion_r274283911
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -67,6 +69,7 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    checkPhase = ''
>      export LC_ALL="en_US.UTF-8"
> +	export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"

```suggestion
    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
    export QT_QPA_PLATFORM=offscreen
```

Convert tab to spaces.

The check phase failed for me. It passed when I used `QT_QPA_PLATFORM=offscreen`. I got this suggestion from https://github.com/therecipe/qt/issues/775
