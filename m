From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hglib: fix tests
Date: Tue, 04 Feb 2020 08:05:59 +0000
Message-ID: <79202.rc374521974@nixpkgs.nixlore.dev>
In-Reply-To: <79202.patch.a745c846d411@nixpkgs.nixlore.dev>
References: <79202@nixpkgs.nixlore.dev> <79202.patch.a745c846d411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79202#discussion_r374521974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hglib/default.nix b/pkgs/development/python-modules/hglib/default.nix
> @@ -14,12 +14,21 @@ buildPythonPackage rec {
> [...]
> +    (fetchpatch {
> +      url = "https://www.mercurial-scm.org/repo/python-hglib/raw-rev/12e6aaef0f6e";
> +      sha256 = "159pmhy23gqcc6rkh5jrni8fba4xbhxwcc0jf02wqr7f82kv8a7x";
> +    })
> +    (fetchpatch {
> +      url = "https://www.mercurial-scm.org/repo/python-hglib/raw-rev/1a318162f06f";
> +      sha256 = "04lxfc15m3yw5kvp133xg8zv09l8kndi146xk3lnbbm07fgcnn1z";
> +    })

do you mind adding comments on why these are necessary, and when they can be removed?
