From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docloud: init at 1.0.375
Date: Tue, 04 Feb 2020 16:04:31 +0000
Message-ID: <78874.c581981908@nixpkgs.nixlore.dev>
In-Reply-To: <78874@nixpkgs.nixlore.dev>
References: <78874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78874#issuecomment-581981908
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair. Thanks for your help with this whole process. It looks like the qiskit-aqua package will be broken then without the qiskit-aqua -> docplex -> docloud dependency, as the docplex dependency is pretty deep, e.g. covered in the README. [ising/docplex.py](https://github.com/Qiskit/qiskit-aqua/blob/caf919bfb30ba5dfc8ba4c10cdaf209973f56a95/qiskit/optimization/ising/docplex.py) and [test_readme_sample.py](https://github.com/Qiskit/qiskit-aqua/blob/ce9808dcc51a9332025fa2258d864ec492faf4e4/test/optimization/test_readme_sample.py).

If I can't get the entire ``qiskit`` package approved, I still propose approving AT LEAST the ``qiskit-terra`` and potentially the ``qiskit-aer`` package, which have fewer exotic dependencies. I can break those into separate PRs if so.
