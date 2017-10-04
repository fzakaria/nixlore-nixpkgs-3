From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Non-NixOS installations need manual rewriting of git hooks on upgrade
Date: Wed, 04 Oct 2017 19:18:50 +0000
Message-ID: <30048.c334261572@nixpkgs.nixlore.dev>
In-Reply-To: <30048@nixpkgs.nixlore.dev>
References: <30048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30048#issuecomment-334261572
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is where the hooks are defined:
https://github.com/gogits/gogs/blob/643c85e9c8fd237912652d14a0535dfddf614d2b/models/repo.go#L774-L776

This is where the hook patterns are filled in:
https://github.com/gogits/gogs/blob/643c85e9c8fd237912652d14a0535dfddf614d2b/models/repo.go#L783

You can see it will use setting.AppPath, which in turn is the executable path: https://github.com/gogits/gogs/blob/ab2c6cb00870991c33a7e7c7a22c47db1f48a9bb/pkg/setting/setting.go#L340

Ssh needs to know what gogs to run, gogs will set its own executable path in hooks when it initializes repositories. Maybe a symlink of the gogs executable should be placed in the data-dir and have the hooks refer to that executable. This will probably require changes to gogs: using a different path compared to AppPath. And creating a symlink from the wrapper script. That last step has shown its downsides.

I'm not sure how to solve this properly for ad-hoc running of gogs.

I think recreating the hooks might be a good-ish option, but it'll require a cmdline option to do that.
