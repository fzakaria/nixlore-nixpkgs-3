From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h11: add pytest5 compatability
Date: Tue, 03 Sep 2019 20:04:45 +0000
Message-ID: <67896.c527617147@nixpkgs.nixlore.dev>
In-Reply-To: <67896@nixpkgs.nixlore.dev>
References: <67896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67896#issuecomment-527617147
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   ERROR: Could not find a version that satisfies the requirement uvloop==0.12.*; sys_platform != "win32" and sys_platform != "cygwin" and platform_python_implementation != "pypy" (from uvicorn==0.8.4) (from versions: none)

That seems unrelated to this PR? uvloop was [updated to 0.13 yesterday](https://github.com/NixOS/nixpkgs/pull/67735). The only other package that appears to depend on h11 in nixpkgs is:

@GrahamcOfBorg build python3Packages.wsproto pythonPackages.wsproto
