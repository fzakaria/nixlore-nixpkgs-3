From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Mon, 09 Dec 2019 19:18:11 +0000
Message-ID: <74619.c563390119@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-563390119
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zope.interface site-packages directory isn't being added as a user site directory.  This prevents its pth file from being processed and this makes it unimportable.

I'm not sure why it isn't added as a user site directory, though.  PYTHONNOUSERSITE=1 *is* set but it was also set before so I don't know if it matters.
