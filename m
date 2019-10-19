From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sat, 19 Oct 2019 06:26:20 +0000
Message-ID: <71375.c544107022@nixpkgs.nixlore.dev>
In-Reply-To: <71375@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#issuecomment-544107022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This file contains what the Python transition will likely look like, the meat being:
> 
> [bb010g/nur-packages:pkgs/development/tools/jq/default.nix@`d212b8f`#L19-L25](https://github.com/bb010g/nur-packages/blob/d212b8f1bf018754b515efd979dca9e5df6e8e16/pkgs/development/tools/jq/default.nix#L19-L25)
> 
> ```nix
> let
>   # from ./docs/Pipfile{,.lock}
>   docsPythonPackages = ps: [
>     ps.jinja2
>     ps.lxml
>     ps.markdown
>     ps.pyyaml_3 or ps.pyyaml
>   ];
> in
> ```
> 
> (I'm not sure how to do this like with Ruby and respect the Pipenv.lock.)

That looks simple enough. Let's not mess with pipenv. I remember having headaches from the last time I used it.
