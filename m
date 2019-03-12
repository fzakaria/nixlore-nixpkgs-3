From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tds_fdw: init a 1.0.8
Date: Tue, 12 Mar 2019 04:04:25 +0000
Message-ID: <57465.rc264514718@nixpkgs.nixlore.dev>
In-Reply-To: <57465.patch.285f421e1145@nixpkgs.nixlore.dev>
References: <57465@nixpkgs.nixlore.dev> <57465.patch.285f421e1145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57465#discussion_r264514718
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
> @@ -0,0 +1,29 @@
> [...]
> +  name = "tds_fdw-${version}";
> +  version = "1.0.8";
> +
> +  buildInputs = [ postgresql freetds ];
> +
> +  src = fetchFromGitHub {
> +    owner  = "tds-fdw";
> +    repo   = "tds_fdw";

```suggestion
    repo   = pname;
```
