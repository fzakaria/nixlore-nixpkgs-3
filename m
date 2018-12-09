From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sun, 09 Dec 2018 10:35:07 +0000
Message-ID: <51731.rc240031679@nixpkgs.nixlore.dev>
In-Reply-To: <51731.patch.f52cb0a6b40d@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.patch.f52cb0a6b40d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240031679
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotstatuschecker/default.nix b/pkgs/development/python-modules/robotstatuschecker/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkPhase = ''
> +    ${python.interpreter} test/run.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool for checking that Robot Framework test cases have expected statuses and log messages";
> +    homepage = https://github.com/robotframework/statuschecker;
> +    license = licenses.mit;

Isn't it Apache 2.0-licensed?

See [comment in `robotstatuschecker.py`](https://github.com/robotframework/statuschecker/blob/1.3/robotstatuschecker.py#L5), [`License` classifier in `setup.py`](https://github.com/robotframework/statuschecker/blob/1.3/setup.py#L14) and [PyPI](https://pypi.org/project/robotstatuschecker/).
