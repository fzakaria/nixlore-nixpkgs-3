From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 16:55:58 +0000
Message-ID: <34494.rc165419536@nixpkgs.nixlore.dev>
In-Reply-To: <34494.rc165397318@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.rc165397318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165419536
X-GitHub-Login: FRidh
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

I wish we could use normalized `pname` but we can't unfortunately because of https://github.com/pypa/warehouse/issues/2537
