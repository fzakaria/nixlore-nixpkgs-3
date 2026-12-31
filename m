From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 13:26:42 +0000
Message-ID: <607250.rc5109511538@nixpkgs.nixlore.dev>
In-Reply-To: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5109511538
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231132642.i14sVU9GyhUxKMnT_5TeBARr7NUs3s_0S-j4ZGnd-y4@z>

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +      --replace-fail '    std::env::var_os("APPIMAGE")
> +            .map(PathBuf::from)
> +            .or_else(|| std::env::current_exe().ok().map(present))' \
> +        '    std::env::var_os("MDM_PROGRAM")
> +            .map(PathBuf::from)
> +            .or_else(|| std::env::var_os("APPIMAGE").map(PathBuf::from))
> +            .or_else(|| std::env::current_exe().ok().map(present))'
> +  '';

Would be a good idea to turn this into `.patch` files
For example:
```nix
patches = [
  ./disable-self-update.patch
  ./use-system-helpers.patch
  ./fix-autostart-path.patch
];
```
