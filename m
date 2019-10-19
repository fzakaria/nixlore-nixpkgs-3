From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Sat, 19 Oct 2019 06:40:03 +0000
Message-ID: <71286.rc336724852@nixpkgs.nixlore.dev>
In-Reply-To: <71286.rc336628724@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.rc336628724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r336724852
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # Several modules have been renamed for python3. ReadTimeout doesn't
> +  # appear to be part of pylibftdi at all...
> +  postPatch = ''
> +    substituteInPlace pylibftdi/examples/bit_server.py --replace \
> +      "BaseHTTPServer" "http.server"
> +
> +    substituteInPlace pylibftdi/examples/bit_server.py --replace \
> +      "cStringIO" "io"

Here's a link to the [upstream issue](https://bitbucket.org/codedstructure/pylibftdi/issues/35/examples-use-python-2-modules).
