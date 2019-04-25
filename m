From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipenv: add virualenv to propagatedBuildInputs.
Date: Thu, 25 Apr 2019 17:13:44 +0000
Message-ID: <60045.c486759962@nixpkgs.nixlore.dev>
In-Reply-To: <60045@nixpkgs.nixlore.dev>
References: <60045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60045#issuecomment-486759962
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that part of the issue is that pipenv doesn't depend on pew anymore 

https://github.com/pypa/pipenv/commit/a5a9583c2df93165a3b2ca5a416ddff5c573800a#diff-2eeaed663bd0d25b7e608891384b7298

So, the code that now creates virtualenvs and activates them is different than when it was first packaged (it requires direct access to virtualenv and it otherwise requires other fixes like the PYTHONPATH one)

pipenv usage of pew was also one of the reasons that I cared about it working properly and why I packaged it in the first place. As you can see, I haven't touched it since and in fact I'm not even using it personally anymore.

Sorry for being an absent maintainer.

After unbreaking the tool, we might want to address the above?
