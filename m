From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Mon, 04 Nov 2019 09:48:00 +0000
Message-ID: <70909.rc341964918@nixpkgs.nixlore.dev>
In-Reply-To: <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev> <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#discussion_r341964918
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/streamlit/default.nix b/pkgs/applications/science/machine-learning/streamlit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  , future, pillow, protobuf, requests, toml, tornado, tzlocal, validators, watchdog
> +  , jinja2, setuptools
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "streamlit";
> +  version = "0.49.0";
> +  format = "wheel";

do you mind leaving a comment as to why wheel is chosen? it's highly not preferred, but seems to be the only distribution
```suggestion
  format = "wheel"; # only distribution available
```
