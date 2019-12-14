From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mavproxy: init at 1.8.17
Date: Sat, 14 Dec 2019 18:10:58 +0000
Message-ID: <75640.rc357930735@nixpkgs.nixlore.dev>
In-Reply-To: <75640.rc357900027@nixpkgs.nixlore.dev>
References: <75640@nixpkgs.nixlore.dev> <75640.rc357900027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75640#discussion_r357930735
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymavlink/default.nix b/pkgs/development/python-modules/pymavlink/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0y9rz3piddzdjpp7d5w9xi6lc9v9b4p4375a5hrfiphrmhds85i3";
> +  };
> +
> +  propagatedBuildInputs = [ future lxml ];
> +
> +  # No tests included in PyPI tarball
> +  doCheck = false;

The PyPI tarball contains generated code for the MAVLink messages. They can be generated at build time, but this requires the message definitions found here: https://github.com/mavlink/mavlink/tree/master/message_definitions/v1.0

The PyPI tarball uses a seemingly random commit (found by manually bisecting to find the commit that matched the tarball): https://github.com/mavlink/mavlink/commit/107cf8823bdbdd68053bbd990e25885c935a48fa

I think we should use the same commit as upstream for compatibility, but I'm not sure it's worth the extra maintenance burden just so we can run the tests.
