From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Tue, 07 Apr 2020 19:12:47 +0000
Message-ID: <83787.r389413635@nixpkgs.nixlore.dev>
In-Reply-To: <83787@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787#pullrequestreview-389413635
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, not sure about this python38 test:
```
builder for '/nix/store/ibwj1z7kdvhbxw7s7mc6a6zhl2cnarp1-python3.8-fcmaes-0.9.5.7.drv' failed with exit code 1; last 10 log lines:
              if limit > ret.fun:
                  break

          assert(limit > ret.fun) # optimization target not reached
  >       assert(max_eval + popsize > ret.nfev) # too much function calls
  E       assert (100000 + 1000) > 101000
  E        +  where 101000 =      fun: -959.640662720851\n    nfev: 101000\n     nit: 102\n  status: 0\n success: True\n       x: array([512.        , 404.23180511]).nfev

  fcmaes/test_cma.py:159: AssertionError
  ========================= 1 failed, 7 passed in 50.53s =========================
cannot build derivation '/nix/store/zfsh1jpm1qp76dqx89hx296jxnbal0bq-env.drv': 2 dependencies couldn't be built
```
