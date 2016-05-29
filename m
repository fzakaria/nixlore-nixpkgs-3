From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tox package broken
Date: Sun, 29 May 2016 12:09:01 +0000
Message-ID: <15224.c222357235@nixpkgs.nixlore.dev>
In-Reply-To: <15224@nixpkgs.nixlore.dev>
References: <15224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15224#issuecomment-222357235
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but the pythonpath exposed by the tox executable in nix pushed a pylib install into the pip invocation
but then the test call (where tox does more isolation) suddenly those packages are not there, thus the builds break

the basci issue is, that pythonpath is a rather bad mechanism to transfer python packages as per system pacakges, and pth files generated work better

wheels are bascially just pythons variant of `.nar` tht doe get unpacked into a python site package folder

when usign them in nix, nix should ensure that the executable scripts and the python path gets constructed in a non-obstrusive manner (i.e. without smearing into the environment variables)
