From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netatalk: 3.1.7 -> 3.1.11
Date: Wed, 08 Nov 2017 03:40:59 +0000
Message-ID: <31377.c342701605@nixpkgs.nixlore.dev>
In-Reply-To: <31377@nixpkgs.nixlore.dev>
References: <31377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31377#issuecomment-342701605
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested all the executable files in result/bin, and there are script files there that depend on python and perl using /usr/bin/env. I'm not sure if that's a problem or not, but it is the same situation as before this patch.

This is fine for optional and almost useless programs, otherwise just add `python` or `perl` to the `nativeBuildInputs` and the default fixup phase will substitute them into scripts. If you don't need to run those scripts, we could merge this as is.

You can also add yourself to `maintainers` to review changes to this package in the future (when we resume notifying maintainers).
