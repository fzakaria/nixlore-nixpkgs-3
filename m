From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Sun, 04 Aug 2019 02:26:35 +0000
Message-ID: <65625.c517968497@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-517968497
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanReeve This should mean that you need an appropriate version of jupyterlab-server as well. We now have:
https://github.com/NixOS/nixpkgs/blob/525eaf407d4edb329ea48f6dc9c6590fb73c779a/pkgs/development/python-modules/jupyterlab_server/default.nix#L12-L13

FYI: There is another attempt at updating jupyterlab to 1.0.4 in #65824 . Turns out, we need to also update the `jsonschema` package.
