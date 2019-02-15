From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops: make overrides build instead of failing with 'nixops-_version_-py2-none-any.whl is not a valid wheel filename'
Date: Fri, 15 Feb 2019 04:59:52 +0000
Message-ID: <41472.c463907331@nixpkgs.nixlore.dev>
In-Reply-To: <41472@nixpkgs.nixlore.dev>
References: <41472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41472#issuecomment-463907331
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the real fix is `substituteInPlace $i --subst-var-by version ${version}` and the rest is refactoring, afaik
