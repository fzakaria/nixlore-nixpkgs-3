From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-forecastio: init at 1.4.0
Date: Mon, 25 Jun 2018 13:50:35 +0000
Message-ID: <42052.rc197803076@nixpkgs.nixlore.dev>
In-Reply-To: <42052.rc197616037@nixpkgs.nixlore.dev>
References: <42052@nixpkgs.nixlore.dev> <42052.rc197616037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42052#discussion_r197803076
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -766,7 +766,7 @@
>      "sensor.cups" = ps: with ps; [ pycups ];
>      "sensor.currencylayer" = ps: with ps; [  ];
>      "sensor.daikin" = ps: with ps; [  ];
> -    "sensor.darksky" = ps: with ps; [  ];
> +    "sensor.darksky" = ps: with ps; [ python-forecastio ];

`parse-requirements.py` works for me as well. You should however rebase onto latest master, where Home Assistant was updated to 0.72.0.
