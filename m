From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Fri, 13 Mar 2020 20:17:45 +0000
Message-ID: <82291.rc392447096@nixpkgs.nixlore.dev>
In-Reply-To: <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r392447096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchgit {
> +    url = https://git.code.sf.net/p/alsamodular/ams.git;
> +    sha256 = "0qdyz5llpa94f3qx1xi1mz97vl5jyrj1mqff28p5g9i5rxbbk8z9";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook qt5.wrapQtAppsHook ];
> +
> +  buildInputs = with qt5; [ alsaLib ladspaH libjack2 fftw zita-alsa-pcmi qtbase qttools ];

Same here. Plus it is a good practice to keep the scope of the with expression as narrow as possible.

```suggestion
  buildInputs = [
    alsaLib
    ladspaH
    libjack2
    fftw
    zita-alsa-pcmi
  ] ++ (with qt5; [
    qtbase
    qttools
  ]);
```
