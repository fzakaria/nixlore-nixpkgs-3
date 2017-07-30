From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-deluge-1.3.13 does not install
Date: Sun, 30 Jul 2017 00:52:13 +0000
Message-ID: <27757.c318869654@nixpkgs.nixlore.dev>
In-Reply-To: <27757@nixpkgs.nixlore.dev>
References: <27757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27757#issuecomment-318869654
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `deluge` does not specify that it only works for `python2`. It fails to install because one of its dependencies only works for Python2, but `nix-env` doesn't check `(propagated)BuildInputs`, it only needs `.name`.
