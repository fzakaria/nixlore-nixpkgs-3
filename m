From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.oauthenticator & dependencies
Date: Thu, 25 Jan 2018 14:25:38 +0000
Message-ID: <34079.c360481294@nixpkgs.nixlore.dev>
In-Reply-To: <34079@nixpkgs.nixlore.dev>
References: <34079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34079#issuecomment-360481294
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh - this is why I was baffled and asking questions about how to really check what is going on: if you remove the `checkInputs` on any of the packages you will see that the build will run tests and they will miss inputs, making the build fail. If I add them, the build is successful but indeed as you note it *claims* no tests are run. From my understanding of the packages, the `checkInputs` are indeed necessary for tests but don't need to be propagated; indeed they are sometimes explicitly listed in the `test-requirements.txt`.
