From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python buildPythonPackage: check and run correct test command
Date: Mon, 14 Dec 2015 21:25:12 +0000
Message-ID: <11715.c164564419@nixpkgs.nixlore.dev>
In-Reply-To: <11715@nixpkgs.nixlore.dev>
References: <11715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11715#issuecomment-164564419
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's my underlying question : how common is that ? I do it this way in some projects because running the entire migration history takes a lot of time when my cleanup phases can only make sure the tables are empty.

Anyway, this not even that much a good example because unless I test against `sqlite`, I need a sql server running with proper credential set-up, which makes tests non reproducible since the test phase do not declare a dependency to a running service.

I also use either the wrapper in the `setup.py` file or the `setup.cfg` file to add options when calling `py.test`. This can be used to activate things such as `pytest-pep8`. But once again, I am not sure how important this is from the nixpkgs perspective. That's an open question ;)
