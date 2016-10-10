From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huginn: init at 2016-09-14
Date: Mon, 10 Oct 2016 22:35:27 +0000
Message-ID: <18590.rc82695734@nixpkgs.nixlore.dev>
In-Reply-To: <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev> <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590#discussion_r82695734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huginn/default.nix b/pkgs/applications/misc/huginn/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +
> +  buildInputs = [env ruby bundler curl postgresql ];
> +
> +  installPhase = ''
> +    export LD_LIBRARY_PATH=${curl.out}/lib:${postgresql}/lib
> +    RAILS_ENV=production APP_SECRET_TOKEN=REPLACE_ME_NOW! DATABASE_ADAPTER=nulldb HUGINN_STATE_PATH=tmp/ SKIP_STORAGE_VALIDATION=true bundle exec rake assets:precompile

this could be break into multiple lines using `\` for readability.
