From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested nox-review invocation in the PR template doesn't work
Date: Sat, 23 Sep 2017 02:31:44 +0000
Message-ID: <29684.c331604911@nixpkgs.nixlore.dev>
In-Reply-To: <29684@nixpkgs.nixlore.dev>
References: <29684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29684#issuecomment-331604911
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look at the code 5f0a7cded718d0092229ba078cb7f0f7733bf636 should fix it for now. But I don't know why the behaviour suddenly changed, might be a bug in `click`.

From the [documentation](http://click.pocoo.org/6/api/):
```
click.command(name=None, cls=None, **attrs)
[...]
The name of the command defaults to the name of the function. If you want to change that, you can pass the intended name as the first argument.
```

And the function is named `wip`.
