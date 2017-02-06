From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ycmd: 2016-01-12 -> 2017-02-03
Date: Mon, 06 Feb 2017 09:00:53 +0000
Message-ID: <22490.c277620698@nixpkgs.nixlore.dev>
In-Reply-To: <22490@nixpkgs.nixlore.dev>
References: <22490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22490#issuecomment-277620698
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the code as it is right now, I inject the following into `__main__.py`:

```python
import os; os.environ['PATH'] = ('{0}:{1}' if os.getenv('PATH', '') != '' else '{1}').format('$program_PATH', os.getenv('PATH', ''))
```

... where `$program_PATH` is substituted with the environment variable that the `wrapPython` hook sets up.

That preserves the behavior of the wrapper script, but I don't know if it's really necessary. In fact, that puts the build-time `python` on `PATH` (as should be expected), which could can then cause problems for some people's use of ycmd -- ycmd will by default attempt to start the JediHTTP with the pthon on `PATH` which will end up being python 2, but that'll cause problems if someone want's to, say in a `shell.nix`, put python 3 on their `PATH` so they can have JediHTTP parse their python 3 project. They can always specify a specific python in their config... but IMO the `PATH` based approach should continue to work.

So, I think I'm not going to try to preserve the `PATH` manipulation -- I don't think it'll cause any problems to do so in this package.
