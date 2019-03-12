From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] findnewest: init at 0.3
Date: Tue, 12 Mar 2019 14:41:44 +0000
Message-ID: <57435.rc264714136@nixpkgs.nixlore.dev>
In-Reply-To: <57435.patch.ce856648f561@nixpkgs.nixlore.dev>
References: <57435@nixpkgs.nixlore.dev> <57435.patch.ce856648f561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57435#discussion_r264714136
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/findnewest/default.nix b/pkgs/development/tools/misc/findnewest/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "0-wiz-0";
> +    repo = "findnewest";
> +    rev = name;
> +    sha256 = "1x1cbn2b27h5r0ah5xc06fkalfdci2ngrgd4wibxjw0h88h0nvgq";
> +  };
> +
> +  buildInputs = [ autoreconfHook ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
```
Probably `autoreconfHook` is only needed at compile time.
