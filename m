From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dash: init at 1.3.0
Date: Fri, 20 Sep 2019 18:08:09 +0000
Message-ID: <69110.rc326743965@nixpkgs.nixlore.dev>
In-Reply-To: <69110.rc326318506@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev> <69110.rc326318506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110#discussion_r326743965
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    dash-table
> +    future
> +    flask
> +    flask-compress
> +    plotly
> +  ];
> +
> +  doCheck = false; # no tests included

Upon further inspection it seems the packages do not include any install tests (which causes the test phase to fail), so I've updated the comment
