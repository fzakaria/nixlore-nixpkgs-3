From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown-macros: init at 0.1.2
Date: Wed, 26 Oct 2016 08:57:34 +0000
Message-ID: <19860.c256288642@nixpkgs.nixlore.dev>
In-Reply-To: <19860@nixpkgs.nixlore.dev>
References: <19860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19860#issuecomment-256288642
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @AbigailBuccaneer. This looks good. There is only one issue, and that is that it seems tests are not run (`Ran 0 tests in 0.000s`). Tests should typically be run. If that's not possible (e.g. because there aren't any tests), then the `checkPhase` should be put to `false`. In this case, it seems the archive doesn't contain any tests, and thus `checkPhase = false;` should be added.
