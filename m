From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qualia: init at 1.0.0
Date: Sat, 07 Jan 2017 19:46:23 +0000
Message-ID: <21740.c271105475@nixpkgs.nixlore.dev>
In-Reply-To: <21740@nixpkgs.nixlore.dev>
References: <21740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21740#issuecomment-271105475
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good. The final step is tests. By default `buildPythonPackage` runs tests and I saw 0 zero tests were found. Unfortunately there's many different ways tests are invoked, so often the default test runner (`python setup.py test`) won't find any. 

I see you added `pytest`. Likely tests are run with `py.test`. Typically it helps checking the archive to see how tests are supposed to run. Also, because sometimes no tests are actually included, in which case we set `doCheck = false;` and include a comment explaining why the tests are disabled.
