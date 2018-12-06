From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.3.8 -> 1.3.9
Date: Thu, 06 Dec 2018 08:15:53 +0000
Message-ID: <51610.c444785792@nixpkgs.nixlore.dev>
In-Reply-To: <51610@nixpkgs.nixlore.dev>
References: <51610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51610#issuecomment-444785792
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think flask-login had running tests before. Tests will only be included in the PyPI tarball from the next version on: https://github.com/maxcountryman/flask-login/blob/master/MANIFEST.in#L2.
Therefore, I think it's okay to leave it like that and have the tests run again after the next upgrade. However, you could alternatively override `src` by providing a complete `src = fetchFromGitHub { ... }`.
