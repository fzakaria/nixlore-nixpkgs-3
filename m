From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Fri, 01 Jan 2027 20:09:34 +0000
Message-ID: <564353.rc5118662123@nixpkgs.nixlore.dev>
In-Reply-To: <564353.rc5118655230@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.rc5118655230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r5118662123
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -3,79 +3,97 @@
> [...]
> +
> +  build-system = [
>      setuptools
> -    requests
> +  ];
> +
> +  # Upstream doesn't supply a version field anywhere, so patching it is out of the question.
> +  dontCheckPythonMetadata = true;

Good to know, thank you.
