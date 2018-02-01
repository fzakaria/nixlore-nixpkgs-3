From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 19:32:02 +0000
Message-ID: <34494.rc165463450@nixpkgs.nixlore.dev>
In-Reply-To: <34494.rc165397318@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.rc165397318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165463450
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -0,0 +1,428 @@
> [...]
> +  "doorbird" = ps: with ps; [  ];
> +  "isy994" = ps: with ps; [  ];
> +  "notify.html5" = ps: with ps; [  ];
> +  "sensor.mvglive" = ps: with ps; [  ];
> +  "arduino" = ps: with ps; [  ];
> +  "xiaomi_aqara" = ps: with ps; [  ];
> +  "rpi_gpio" = ps: with ps; [  ];
> +  "remember_the_milk" = ps: with ps; [ httplib2 ];

The attributes need to be called exactly as the components in order to generate a list of used components from the config. Otherwise I would have to write a function in Nix that normalizes names and then I'd have to recursively list all attribute paths of the config, normalize them and check if they appear in `comonent-packages.nix`.
