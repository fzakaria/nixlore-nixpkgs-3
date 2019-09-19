From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 16:09:35 +0000
Message-ID: <69088.rc326260613@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326254524@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326254524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326260613
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    python3Packages.pyqt5_with_qtwebkit
> +    python3Packages.dateparser
> +    python3Packages.jinja2
> +  ];
> +
> +  buildInputs = [
> +    python3Packages.pygments

My understanding was that `buildInputs` are only available at build time, while `propagatedBuildInputs` are also available at runtime, but that may be completely wrong. When I originally made the package, I took care to only stick things in propagated, if the browser didn't work without them ... but there may well have been holes in my ad-hoc testing.
