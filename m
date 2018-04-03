From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vxi11: init at 0.9
Date: Tue, 03 Apr 2018 08:41:24 +0000
Message-ID: <38058.c378174142@nixpkgs.nixlore.dev>
In-Reply-To: <38058@nixpkgs.nixlore.dev>
References: <38058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38058#issuecomment-378174142
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Please specify an appropriate checkPhase, e.g.
```
checkInputs = [ nose ];
checkPhase = ''
  nosetests
'';
```
or set `doCheck = false` if the tests require manual intervention (also add a comment on why they are disabled in that case).
