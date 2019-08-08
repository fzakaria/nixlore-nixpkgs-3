From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elpi: 1.4.1 -> 1.6.0, and coq-elpi
Date: Thu, 08 Aug 2019 18:59:19 +0000
Message-ID: <66183.rc312195271@nixpkgs.nixlore.dev>
In-Reply-To: <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
References: <66183@nixpkgs.nixlore.dev> <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66183#discussion_r312195271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "188avk9irwjsbs5ya4ka01mpk3vw4397kv2rmsncqrrrsa1pdddk";
> +  };
> +};
> +  param = params."${coq.coq-version}";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "coq${coq.coq-version}-elpi-${param.version}";

not sure if this is more right, but I think this is "more correct"
```suggestion
  name = "coq-${coq.coq-version}-${coq.ocamlPackages.elpi.name}";
```
"coq8.10-elpi-master" as name to "coq-8.10-elpi-1.6.0"

however, since you're taking depending on a specific commit, the normal convention is
```suggestion
  pname = "coq-elpi";
  version = "unstable-2019-08-02";
```
I don't think i've seen a package that had dependencies as part of the title.
