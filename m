From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.faker: fix build
Date: Tue, 07 May 2019 23:24:36 +0000
Message-ID: <61110.c490289915@nixpkgs.nixlore.dev>
In-Reply-To: <61110@nixpkgs.nixlore.dev>
References: <61110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61110#issuecomment-490289915
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try feeding the `checkInputs` an ad-hoc `pytest` which has been overridden with your `more-itertools5`:

`(pytest.override { more-itertools = more-itertools5; })`

and if `pytest` won't accept `more-itertools5` for being too old you could try your luck with `pytest_3`. If you do this you'll probably need to thread this new `pytest` back in to the `pytestrunner` you use.
