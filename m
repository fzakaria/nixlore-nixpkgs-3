From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 11:21:45 +0000
Message-ID: <45055.rc210239147@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210235599@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210235599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210239147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "slack-cli";
> +    rev = "v${version}";
> +    sha256 = "022yr3cpfg0v7cxi62zzk08vp0l3w851qpfh6amyfgjiynnfyddl";
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;

fwiw:

```
$ git grep -w 'nativeBuildInputs = .*makeWrapper' | wc -l
     444
$ git grep -w 'buildInputs = .*makeWrapper' | wc -l
     474
```
