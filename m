From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Sat, 07 Dec 2019 14:53:47 +0000
Message-ID: <74619.c562857711@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-562857711
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There only appears to be a single zope package installed as a dependency here, so collisions between multiple zope packages doesn't seem to be the issue here.  Also, it seems like that would manifest as a collision being reported rather than a test suite failure.

And the zope_interface dependency is correctly declared in `propagatedBuildInputs` (I think it is correct to put python dependencies in either buildInputs or propagatedBuildInputs).

The failure looks a lot like another one I am trying to track down which appears to have been introduced in 90be4c2c7875c9487508d95b5c638d97e2903ada.  

And ... indeed.  I can reproduce the reporter's failure on that revision but the build succeeds on the prior revision.  I don't understand *why* though.
