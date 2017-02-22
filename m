From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.snakeviz: init at 0.4.1
Date: Wed, 22 Feb 2017 13:22:32 +0000
Message-ID: <23061.c281667474@nixpkgs.nixlore.dev>
In-Reply-To: <23061@nixpkgs.nixlore.dev>
References: <23061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23061#issuecomment-281667474
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I disabled tests for now, but it seems like the buildPythonPackage function only runs tests through 'setup.py test'. The upstream uses a test_snakeviz.py script to run their tests that isn't run from setup.py. Is there a good way to work around this? It isn't clear from the documentation on buildPythonPackage how to modify the test phase, unless I should just rewrite the whole installCheck phase.
