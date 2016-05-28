From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update and fix beancount
Date: Sat, 28 May 2016 08:52:31 +0000
Message-ID: <15753.c222298006@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753#issuecomment-222298006
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I run into issues as pythonPackages.google does not provide google.appengine. Can someone help me investigate? 

You likely need https://pypi.python.org/pypi/google-appengine

> I also added uritemplate which seems to be uritemplate_py renamed and in a new version. Maybe @pSub could help investigate what to do here. Update uritemplate_py or add a new package for the renamed project?

The name of the actual Python package is different, so they won't be compatible. Therefore, add a separate expression.

Also, in the commit name prefix all Python packages with `pythonPackages.`
