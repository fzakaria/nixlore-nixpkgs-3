From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: init at 2.1.0
Date: Sun, 05 Mar 2017 10:45:15 +0000
Message-ID: <23459.rc104309648@nixpkgs.nixlore.dev>
In-Reply-To: <23459.patch.0aa29fa4d8a8@nixpkgs.nixlore.dev>
References: <23459@nixpkgs.nixlore.dev> <23459.patch.0aa29fa4d8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23459#discussion_r104309648
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    gnome2.GConf
> +    libgnome_keyring
> +  ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +  buildInputs = [ makeWrapper ];
> +
> +  installPhase = ''

Please indent the string in installPhase:

```
  installPhase = ''
    mkdir -p "$out/opt/gitkraken"
    ...
  '';
