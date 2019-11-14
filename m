From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernix: v0.2.0
Date: Thu, 14 Nov 2019 18:03:30 +0000
Message-ID: <73385.rc346463485@nixpkgs.nixlore.dev>
In-Reply-To: <73385.patch.c07a4675a3b0@nixpkgs.nixlore.dev>
References: <73385@nixpkgs.nixlore.dev> <73385.patch.c07a4675a3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73385#discussion_r346463485
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernix/default.nix b/pkgs/applications/networking/cluster/kubernix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "saschagrunert";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "04dzfdzjwcwwaw9min322g30q0saxpq5kqzld4f22fmk820ki6gp";
> +  };
> +
> +  cargoSha256 = "0n5k0ganbl6rwqskwdgvvxplwwzj5h90k9brkla4nq5w2rlqnrjl";
> +  doCheck = false;

can you try to scope the tests? I under stand a lot of them fail. Something like:
```suggestion
  checkPhase = "cargo test --test config";
```
