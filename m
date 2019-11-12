From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Tue, 12 Nov 2019 17:01:05 +0000
Message-ID: <73254.c552986811@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-552986811
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to have a test that would try to run pipenv install <something> after the build is completed so we catch a potential future regression like this one? I can give it a stab.

Unfortunately that can't really be done in a sandbox environment. Would need to prefetch the dependencies like @FRidh states.

You could have a testScript which does the installation steps. But you would need to mention it in the expression, and it would have to be ran manually, not as part of the build. Not particularly elegant, but it's more than nothing.
