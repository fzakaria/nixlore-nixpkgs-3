From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Tue, 12 Dec 2017 19:55:43 +0000
Message-ID: <32602.c351175094@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351175094
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That typically happens when Python 2 and 3 packages get mixed during a build. Both packages have the interpreter in `propagatedBuildInputs`, and the interpreters each a setup hook that extend to the same `PYTHONPATH`. That causes trouble. In this case, certain Python 2 applications are added in the build when tests are enabled. I suggest for now disabling tests for Python 3 builds.
