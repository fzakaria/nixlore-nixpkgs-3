From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Tue, 22 Oct 2019 21:45:09 +0000
Message-ID: <70909.rc337765366@nixpkgs.nixlore.dev>
In-Reply-To: <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev> <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#discussion_r337765366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/streamlit/default.nix b/pkgs/applications/science/machine-learning/streamlit/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  , altair, astor, base58, blinker, boto3, botocore, click, enum-compat
> +  , future, pillow, protobuf, requests, toml, tornado, tzlocal, validators, watchdog
> +  , jinja2, setuptools
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "streamlit";
> +  version = "0.47.4";

i would move format up, sorry for the last minute changes
```suggestion
  version = "0.47.4";
  format = "wheel";
```
