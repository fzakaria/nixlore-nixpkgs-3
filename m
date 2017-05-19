From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible: Module maven_artifact.py missing dependency
Date: Fri, 19 May 2017 10:57:21 +0000
Message-ID: <25869.c302673392@nixpkgs.nixlore.dev>
In-Reply-To: <25869@nixpkgs.nixlore.dev>
References: <25869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25869#issuecomment-302673392
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `maven_artifact.py` file is run as as a script. That means it would have to be wrapped with `wrapPythonProgramsIn`. However, it might be the case that it is *also* used as a Python module and thus has to be importable. With our current Python infra, we can't support both, because that would result in the [same issue](https://github.com/NixOS/nixpkgs/issues/24263) as we have with `hplip`.
