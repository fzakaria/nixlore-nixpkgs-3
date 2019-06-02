From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache Flume Initial Package 1.9.0
Date: Sun, 02 Jun 2019 00:13:10 +0000
Message-ID: <58728.rc289622114@nixpkgs.nixlore.dev>
In-Reply-To: <58728.patch.d6b443fc396c@nixpkgs.nixlore.dev>
References: <58728@nixpkgs.nixlore.dev> <58728.patch.d6b443fc396c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58728#discussion_r289622114
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-flume/default.nix b/pkgs/servers/apache-flume/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +in
> +
> +with versionMap.${majorVersion};
> +
> +stdenv.mkDerivation rec {
> +  version = "${flumeVersion}";
> +  name = "apache-flume-${version}";

```suggestion
  pname = "apache-flume";
```

`pname` appends the version name on its own.
