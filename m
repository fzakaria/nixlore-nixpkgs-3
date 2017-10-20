From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: indicate whether a derivation provides a Python module
Date: Fri, 20 Oct 2017 18:45:08 +0000
Message-ID: <30606.c338291083@nixpkgs.nixlore.dev>
In-Reply-To: <30606@nixpkgs.nixlore.dev>
References: <30606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30606#issuecomment-338291083
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl certain inputs are only needed at build or test time. Also, non-python dependencies should not be added to `PYTHONPATH`.

Certain things can be done in `sh` but I'm actually trying to get rid of that because its brittle and because you cannot guarantee that your module belongs to the interpreter for which you seek the modules.
