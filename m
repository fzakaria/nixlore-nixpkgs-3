From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.math-classes: init at 2016-06-08
Date: Sat, 28 Jan 2017 07:29:47 +0000
Message-ID: <22149.c275832963@nixpkgs.nixlore.dev>
In-Reply-To: <22149@nixpkgs.nixlore.dev>
References: <22149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22149#issuecomment-275832963
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     export COQPATH=$PWD/src

You probably need to append your local path to the current list of coq
search paths, as in `COQPATH=$PWD/src:$COQPATH`. Otherwise, it means
that coq libraries are only searched in `./src`.
