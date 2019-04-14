From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3
Date: Sun, 14 Apr 2019 14:39:10 +0000
Message-ID: <59431.c482989593@nixpkgs.nixlore.dev>
In-Reply-To: <59431@nixpkgs.nixlore.dev>
References: <59431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59431#issuecomment-482989593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really see the connection to `WebOb`

If you use `pytest_3` for `pygal`, you'll get
```
Found duplicated packages in closure for dependency 'pytest':
  pytest 3.10.1 (/nix/store/b7z68j94dfmfcyl371pqr6ggdsrggwk0-python3.7-pytest-3.10.1/lib/python3.7/site-packages)
  pytest 4.2.1 (/nix/store/jky420fbml8s6b563zzfci3wicni0f5b-python3.7-pytest-4.2.1/lib/python3.7/site-packages)
```
which is due to `WebOb`.
