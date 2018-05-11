From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Fri, 11 May 2018 16:39:05 +0000
Message-ID: <40353.c388417901@nixpkgs.nixlore.dev>
In-Reply-To: <40353@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#issuecomment-388417901
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

You have to specify an appropriate `checkPhase`.

> UnicodeDecodeError: 'ascii' codec can't decode byte 0xe2 in position 6050: ordinal not in range(128)

This probably means you have to set `LC_ALL` and add `glibcLocales` to `nativeBuildInputs`.
