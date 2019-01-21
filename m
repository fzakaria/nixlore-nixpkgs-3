From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package multiple python modules
Date: Mon, 21 Jan 2019 11:28:58 +0000
Message-ID: <54413.rc249414743@nixpkgs.nixlore.dev>
In-Reply-To: <54413.rc249413024@nixpkgs.nixlore.dev>
References: <54413@nixpkgs.nixlore.dev> <54413.rc249413024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54413#discussion_r249414743
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/braintree/default.nix b/pkgs/development/python-modules/braintree/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # pypi release does not include tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python library for integration with Braintree.";

Fixed, there and at a couple other places.
