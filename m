From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jenkins: 1.3.0 -> 1.4.0
Date: Thu, 07 Feb 2019 23:33:10 +0000
Message-ID: <55340.c461635567@nixpkgs.nixlore.dev>
In-Reply-To: <55340@nixpkgs.nixlore.dev>
References: <55340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55340#issuecomment-461635567
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Noticed that you didn't pull in all the deps `test-requirements.txt` which I suppose is fine.

Yeah. Upstream put several development tools into `test_requires` (like `pre-commit`) that aren't packagd in `nixpkgs` and may be helpful in development, but aren't necessary to get the test suite running.

> Though I did see some warnings when the tests were running

The code [yields warnings](https://github.com/openstack/python-jenkins/blob/5d1bb50bc371bfc9fc3aab109f344740890b4d64/jenkins/__init__.py#L333-L336) if extra headers for Jenkins requests are set. If I understand the code right, this happens in [some testcases](https://github.com/openstack/python-jenkins/blob/811a6cffc81fe2d915d6e3d3987de9058fcfa630/tests/test_jenkins.py#L143-L145) and is actually fine.
