From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Tue, 06 Jan 2026 21:18:55 +0000
Message-ID: <69637.rc2666331770@nixpkgs.nixlore.dev>
In-Reply-To: <69637.patch.a14170c6b58c@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.patch.a14170c6b58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r2666331770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pagelabels/default.nix b/pkgs/development/python-modules/pagelabels/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "07as5kzyvj66bfgvx8bph8gkyj6cgm4lhgxwb78bpdl4m8y8kpma";
> +  };
> +
> +  buildInputs = [ pdfrw ];

This is an obvious mistake - it should have been `propagatedBuildInputs`.
