From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python-modules: fix httpbin by adding all the deps
Date: Fri, 19 Jan 2018 20:31:33 +0000
Message-ID: <33615.rc162725254@nixpkgs.nixlore.dev>
In-Reply-To: <33615.patch.c88d74b2f00d@nixpkgs.nixlore.dev>
References: <33615@nixpkgs.nixlore.dev> <33615.patch.c88d74b2f00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33615#discussion_r162725254
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytzdata/default.nix b/pkgs/development/python-modules/pytzdata/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1wi3jh39zsa9iiyyhynhj7w5b2p9wdyd0ppavpsrmf3wxvr7cwz8";
> +  };
> +
> +  # No tests
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Official timezone database for Python";

This is the description on its website, but I do not see anything official about it. Could you change it to "Timezone database for Python"?

It is quite unfortunate that it ships an outdated version of tzdata rather than using system tzdata, but this is out of scope of this PR.
