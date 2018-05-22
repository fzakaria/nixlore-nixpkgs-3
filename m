From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: init at 1.13.0
Date: Tue, 22 May 2018 21:51:56 +0000
Message-ID: <40527.c391152678@nixpkgs.nixlore.dev>
In-Reply-To: <40527@nixpkgs.nixlore.dev>
References: <40527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40527#issuecomment-391152678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to fix

> OK (skipped=14)
/bin/sh: openssl: not found
/bin/sh: ssh: not found

we'd probably have to add `openssl` and `openssh` to `checkInputs`. But we don't need to because the tests seem to be skipped when the executables are not present.
