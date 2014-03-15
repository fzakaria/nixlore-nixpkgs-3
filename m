From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: Add option to not pass old-and-unmanageable.
Date: Sat, 15 Mar 2014 09:27:22 +0000
Message-ID: <1956.c37721446@nixpkgs.nixlore.dev>
In-Reply-To: <1956@nixpkgs.nixlore.dev>
References: <1956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1956#issuecomment-37721446
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was afraid of that. It overrides the install command, so monkeypatching won't work. Just for the record, Python packaging sucks.

I'd rather see you patch `distutils` import  to be `setuptools`. Needs a bit more thinking how we should handle such cases.
