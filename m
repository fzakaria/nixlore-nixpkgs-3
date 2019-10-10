From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rcfile: init at 0.1.4
Date: Thu, 10 Oct 2019 22:10:06 +0000
Message-ID: <70925.c540820410@nixpkgs.nixlore.dev>
In-Reply-To: <70925@nixpkgs.nixlore.dev>
References: <70925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70925#issuecomment-540820410
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may as well set `doCheck = false;` and not bother with the `nose` dependency as the single test module in the project is not included in the pypi tarball. Grabbing the source from github instead (often a solution for this) is made painful by the releases not being tagged in the repo. Also, the tests don't actually _use_ `nose`, that check in `setup.py` must be historic...
