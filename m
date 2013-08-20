From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setuptools broken on Darwin
Date: Tue, 20 Aug 2013 11:46:53 +0000
Message-ID: <846.c22939353@nixpkgs.nixlore.dev>
In-Reply-To: <846@nixpkgs.nixlore.dev>
References: <846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/846#issuecomment-22939353
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Upgraded setuptools that has failing test on darwin due to our isolation.

The failing test seems to be because of encoding issues.

Would be nice if someone tried to upgrade setuptools to 1.0 on darwin and see if that fixes it. Otherwise we can just disable tests for setuptools when platform is darwin.
