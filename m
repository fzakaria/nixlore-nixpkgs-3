From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-process-exporter: init at 0.5.0
Date: Thu, 05 Sep 2019 09:55:10 +0000
Message-ID: <68131.rc321172617@nixpkgs.nixlore.dev>
In-Reply-To: <68131.patch.bf9fd00b2ee3@nixpkgs.nixlore.dev>
References: <68131@nixpkgs.nixlore.dev> <68131.patch.bf9fd00b2ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68131#discussion_r321172617
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/process-exporter.nix b/pkgs/servers/monitoring/prometheus/process-exporter.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "process-exporter";
> +    rev = "v${version}";
> +    sha256 = "129vqry3l8waxcyvx83wg0dvh3qg4pr3rl5fw7vmhgdzygbaq3bq";
> +  };
> +
> +   postPatch = ''
> +    substituteInPlace proc/read_test.go --replace /bin/cat cat
> +    '';

```suggestion
  '';
```
