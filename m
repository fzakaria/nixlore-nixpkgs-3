From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: init at 2.9.8
Date: Thu, 30 Apr 2020 07:45:41 +0000
Message-ID: <86032.rc417818583@nixpkgs.nixlore.dev>
In-Reply-To: <86032.patch.ad9496fb40d7@nixpkgs.nixlore.dev>
References: <86032@nixpkgs.nixlore.dev> <86032.patch.ad9496fb40d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86032#discussion_r417818583
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    cfitsio indilib xplanet
> +  ];
> +
> +  meta = with lib; {
> +    description = "Virtual planetarium astronomy software";
> +    homepage = "https://kde.org/applications/education/org.kde.kstars";
> +    longDescription = "It provides an accurate graphical simulation of the night sky, from any location on Earth, at any date and time. The display includes up to 100 million stars, 13,000 deep-sky objects,all 8 planets, the Sun and Moon, and thousands of comets, asteroids, supernovae, and satellites. For students and teachers, it supports adjustable simulation speeds in order to view phenomena that happen over long timescales, the KStars Astrocalculator to predict conjunctions, and many common astronomical calculations";

```suggestion
    longDescription = ''
      It provides an accurate graphical simulation of the night sky, from any location on Earth, at any date and time.
      The display includes up to 100 million stars, 13.000 deep-sky objects, all 8 planets, the Sun and Moon, and thousands of comets, asteroids, supernovae, and satellites.
      For students and teachers, it supports adjustable simulation speeds in order to view phenomena that happen over long timescales, the KStars Astrocalculator to predict conjunctions, and many common astronomical calculations.
    '';
```
