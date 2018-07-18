From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: init at 0.2.6
Date: Wed, 18 Jul 2018 07:52:40 +0000
Message-ID: <43720.c405842777@nixpkgs.nixlore.dev>
In-Reply-To: <43720@nixpkgs.nixlore.dev>
References: <43720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43720#issuecomment-405842777
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I didn't understand is why `nix_run_setup` test would result in a segmentation fault. The current `imgaug.tar.gz` does not bundle any tests in the source archive so there are no tests to run anyway. But can there be a better error than just segmentation fault?

Looks like a regression in Python 3 (maybe `setuptools`) since it does not happen with Python 2 and the Nixpkgs code is exactly the same for both.
