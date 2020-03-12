From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 04:38:11 +0000
Message-ID: <82371.rc391397440@nixpkgs.nixlore.dev>
In-Reply-To: <82371.patch.c7b72f6d93a4@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev> <82371.patch.c7b72f6d93a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371#discussion_r391397440
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -168,6 +170,7 @@ mapAliases ({
>    google-gflags = gflags; # added 2019-07-25
>    googleAuthenticator = google-authenticator; # added 2016-10-16
>    grantlee5 = libsForQt5.grantlee;  # added 2015-12-19
> +  graphite-web = throw "removed, unmaintained in nixpkgs"; # added 2020-03-11

The error message should include that this is about `graphite-web`, same for `waitress-django`. Because otherwise people just get "error: removed, unmaintained in nixpkgs" which wouldn't be very informative :)
