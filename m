From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wafHook imports python2
Date: Mon, 23 Sep 2019 17:39:20 +0000
Message-ID: <69305.c534205526@nixpkgs.nixlore.dev>
In-Reply-To: <69305@nixpkgs.nixlore.dev>
References: <69305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69305#issuecomment-534205526
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wafHook should probably not depend on python2. Or at least it should just be used as a fallback. The way waf works, the "waf" script is vendored in, and we have no guarantee which version it is, or wheter it support python3. So it should just provide python if the package hasn't otherwise pulled in a python dependency. See something like this:

https://github.com/NixOS/nixpkgs/compare/master...matthewbauer:waf-python3?expand=1
