From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Wed, 11 Sep 2019 11:33:14 +0000
Message-ID: <68097.c530340446@nixpkgs.nixlore.dev>
In-Reply-To: <68097@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#issuecomment-530340446
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> release source on GitHub is showing version 0.0.2 (9 Sep 2018) . On https://pypi.org labelbox 2.0.1 (3 Sep 2019) is available. 

interesting... I wonder how they are doing releases then...

> when i tried to build labelbox-python from GitHub it used pipenv and is causing access related issues. not sure how to proceed on this

So, $HOME is usually set to "/homeless-shelter", and this is intentional so that the builds aren't leaking into the system. generally I do `HOME=$TMPDIR` for things like tests, but for builds im not sure what the right answer is, as it may need some of those artifacts later. I also don't have much experience with pipenv builds.
