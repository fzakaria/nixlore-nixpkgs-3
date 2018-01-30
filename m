From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Tue, 30 Jan 2018 12:27:14 +0000
Message-ID: <31492.c361578460@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-361578460
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, tensorflow 1.5.0 now requires numpy 1.14, but nixpkgs has an issue with that version: https://github.com/NixOS/nixpkgs/issues/33559

Some weirdness:
- if I change the numpy version in nixpkgs, the build goes through but it does not actually change the version of numpy. Apparently there is a weird fallback mechanism in fetchPypi with makes it pick the wrong version as long as the sha256 match.
- On pypi, the tensorflow claims to depend on numpy 1.13 only.
