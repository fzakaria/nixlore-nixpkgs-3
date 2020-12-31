From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 04:39:25 +0000
Message-ID: <85827.rc550394929@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550364088@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550364088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550394929
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +      fetchSubmodules = true;
> +    };
> +    # just for submodule IIRC
> +    nativeBuildInputs = [ git ];
> +  };
> +
> +  # resholve's primary dependency is this developer build of the oil shell.
> +  oildev = python27.pkgs.buildPythonPackage rec {

> BTW, all those dependencies should be separate packages inside `pkgs/development/python-modules`, and the main package should use them as `buildDependencies`. BTW, having oilshell and maybe oildev available in `all-packages` is probably a good idea, since those packages are kinda interesting. You could, for example, open a PR with only `oildshell`, `oildev` and maybe `py-yajl`, making it easier to review only those dependencies. Afterwards you could make this PR depends on those dependencies.

I have reservations about this. 

I'm happy to break these out if there's a clear imperative, but they are all pretty idiomatic (and all ultimately subservient to the oildev package itself). I don't anticipate them adding standalone value to nixpkgs in the short run.

1. The Oil shell already has a binary user package included here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/oil/default.nix
2. oildev isn't (for now) a _real thing_ that the Oil project intentionally publishes--it's a fiction created by forcibly patching-and-packaging Oil's python code in order to build resholve
    - Because these Python APIs aren't intentionally published for external consumption and Oil is still a fast-changing young project, they aren't stable. I'd be very surprised if more than one consumer could share a single version of it for long.
    - AFAIK resholve is the only consumer of this. No one's asked me about using it.
    - resholve still needs [~140 lines of code](https://github.com/abathur/resholve/blob/d990fc06b504d761ff811bd1ad8075bdceb61dd0/resholve#L23-L161) just to monkeypatch all of oil's packages into a unified oil.* namespace. If anyone used it without this shim, all of its subpackages would leak into the root Python package namespace.
    - I can't guarantee any Oil code paths that resholve doesn't exercise actually work.
    - Because resholve is very tightly coupled to Oil's internal Python APIs, there's a fair chance any update of this would break it.
3. [py-yajl](https://github.com/oilshell/py-yajl) is Oil's fork of https://github.com/rtyler/py-yajl. They've modified it, dropped tests they don't need, and cut code they don't use. I have no idea how suitable it is or isn't for general use. Oil has made no attempt to promote their py-yajl fork, it has no stars, and I have zero reason to expect that Oil would support it in any way.
