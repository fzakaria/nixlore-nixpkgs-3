From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Wed, 09 May 2018 06:42:32 +0000
Message-ID: <39153.rc186943843@nixpkgs.nixlore.dev>
In-Reply-To: <39153.patch.83b389394b8e@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev> <39153.patch.83b389394b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#discussion_r186943843
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix b/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      --replace "Exec=lightdm-mini-greeter" "Exec=$out/bin/lightdm-mini-greeter"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A minimal, configurable, single-user GTK3 LightDM greeter";
> +    homepage = https://github.com/prikhi/lightdm-mini-greeter;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ];

If you could add yourself as maintainer, this becomes a little easier to merge.
