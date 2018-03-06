From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib fails to install for python27 due to collision
Date: Tue, 06 Mar 2018 08:24:25 +0000
Message-ID: <36368.c370701209@nixpkgs.nixlore.dev>
In-Reply-To: <36368@nixpkgs.nixlore.dev>
References: <36368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36368#issuecomment-370701209
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct. It works with Python 3 because of PEP 420. For 2.7 this error is expected behavior. The solution is in the manual:
> Python 2 namespace packages may provide __init__.py that collide. In that case python.buildEnv should be used with ignoreCollisions = true.
