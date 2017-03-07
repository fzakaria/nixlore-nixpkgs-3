From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: init at 2.1.0
Date: Tue, 07 Mar 2017 02:35:12 +0000
Message-ID: <23459.rc104576744@nixpkgs.nixlore.dev>
In-Reply-To: <23459.rc104562457@nixpkgs.nixlore.dev>
References: <23459@nixpkgs.nixlore.dev> <23459.rc104562457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23459#discussion_r104576744
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mkdir "$out/bin"
> +    ln -s "$out/opt/gitkraken/gitkraken" "$out/bin/gitkraken"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.gitkraken.com/;
> +    description = "The downright luxurious and most popular Git client for Windows, Mac & Linux";
> +    license = licenses.unfreeRedistributable;

It's actually the other way round. This would allow us to distribute the binaries.

But their [EULA](https://www.gitkraken.com/eula) states distribution is prohibited, so this should be `licenses.unfree`.
