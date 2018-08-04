From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: explicitly use python2Packages
Date: Sat, 04 Aug 2018 08:09:54 +0000
Message-ID: <44413.c410432784@nixpkgs.nixlore.dev>
In-Reply-To: <44413@nixpkgs.nixlore.dev>
References: <44413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44413#issuecomment-410432784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the problem is that ansible-lint must use the same `python` as ansible.
That means that anyway, we should override `ansible` in the ansible-lint expression. However, we should probably stick to `python2` because ansible deliberately uses `python2`: https://github.com/NixOS/nixpkgs/pull/40277#discussion_r187281450.
Also, it's kind of strange that ansible is in `propagatedBuildInputs` but not in `pythonPackages`. We should probably update the ansible expression to use `buildPythonApplication` and use `toPythonModule` in ansible-lint. What does @FRidh think?
