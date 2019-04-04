From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseradio: init at 0.2
Date: Thu, 04 Apr 2019 21:04:04 +0000
Message-ID: <58970.rc272367025@nixpkgs.nixlore.dev>
In-Reply-To: <58970.patch.810df3f55c29@nixpkgs.nixlore.dev>
References: <58970@nixpkgs.nixlore.dev> <58970.patch.810df3f55c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58970#discussion_r272367025
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/curseradio/default.nix b/pkgs/applications/audio/curseradio/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  version = "0.2";
> +  name    = "curseradio-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner  = "chronitis";
> +    repo   = "curseradio";

```suggestion
    repo   = pname;
```

Usually reuse `pname` there also.
