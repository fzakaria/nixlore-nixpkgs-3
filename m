From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.uwsgi: python{2,3}Packages ignore PropagatedBuildInputs of inputs
Date: Wed, 17 Feb 2016 19:22:40 +0000
Message-ID: <13060.c185361702@nixpkgs.nixlore.dev>
In-Reply-To: <13060@nixpkgs.nixlore.dev>
References: <13060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13060#issuecomment-185361702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me start with saying I am not familiar with uwsgi at all. Even so this looks somewhat similar to https://github.com/NixOS/nixpkgs/pull/13050 (check the outdated comments).

A general solution to such import problems is to make sure `pkgs.my-flask-app` goes via `python-packages.nix`. There have been many issues with packages when that wasn't the case. Maybe this helps...
