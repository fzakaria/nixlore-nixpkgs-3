From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 30 Jul 2019 00:55:59 +0000
Message-ID: <65480.rc308495084@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r308495084
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    grep -l -R ${qtbase.out}/lib/qt- | while read f; do
> +      substituteInPlace $f --replace ${qtbase.out} $out
> +    done || :
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Martchus/syncthingtray";
> +    description = "Tray application and Dolphin/Plasma integration for Syncthing ";

Extra at end.
