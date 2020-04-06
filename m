From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Mon, 06 Apr 2020 20:39:28 +0000
Message-ID: <78772.c610024665@nixpkgs.nixlore.dev>
In-Reply-To: <78772@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#issuecomment-610024665
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (this will probably time out b/c the tests in `python37Packages.qiskit-aqua` take > 3600s on ofborg. I can disable a few more of them if preferred). Does anyone know if there are similar timeout issues on Hydra?

Yes, please get this <10mins. My main push for tests in python packages is to prevent the case where packages are trivially broken (broken imports, python interpreter changes). In general, just unit tests should be ran. Hopefully upstream is doing the more in-depth integration tests which cover all use cases.
