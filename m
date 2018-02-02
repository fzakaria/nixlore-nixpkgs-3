From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Fri, 02 Feb 2018 12:58:46 +0000
Message-ID: <34493.c362579559@nixpkgs.nixlore.dev>
In-Reply-To: <34493@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#issuecomment-362579559
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are ok with `NOSE_EXCLUDE=test_03_create_repo,test_04_is_repo,test_02__get_group_from_host nosetests -v tests/unit_tests.py`
So I'm going to push an amended commit with this line as checkPhase.

Note that the tests are passing with just `nosetests -v tests/unit_tests.py` inside a `nix-shell --pure` but I guess that the 3 failing tests are trying to write into the store...
