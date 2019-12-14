From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mavproxy: init at 1.8.17
Date: Sat, 14 Dec 2019 18:23:27 +0000
Message-ID: <75640.rc357931297@nixpkgs.nixlore.dev>
In-Reply-To: <75640.rc357900040@nixpkgs.nixlore.dev>
References: <75640@nixpkgs.nixlore.dev> <75640.rc357900040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75640#discussion_r357931297
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymavlink/default.nix b/pkgs/development/python-modules/pymavlink/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "2.4.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0y9rz3piddzdjpp7d5w9xi6lc9v9b4p4375a5hrfiphrmhds85i3";
> +  };
> +
> +  propagatedBuildInputs = [ future lxml ];

this is technically incorrect (it should only be needed for python2), but it's an upstream issue. All good to leave it in propagatedBuildInputs, I think the closure size addition is small anyway.
