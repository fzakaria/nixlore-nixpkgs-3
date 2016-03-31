From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Thu, 31 Mar 2016 07:19:36 +0000
Message-ID: <14237.c203793574@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#issuecomment-203793574
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapPythonPrograms` is intended for `buildPythonPackage` and `buildPythonApplication`. It indeed works only with scripts that have `python` in the shebang.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/wrap.sh

Because you're not using `buildPythonPackage` you might want to use `pythonPath` instead of, or additionally to, `propagatedBuildInputs` to get `sqlite3` working.
