From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: install all outputs into the final store path
Date: Thu, 18 Apr 2019 09:48:42 +0000
Message-ID: <59487.c484431410@nixpkgs.nixlore.dev>
In-Reply-To: <59487@nixpkgs.nixlore.dev>
References: <59487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59487#issuecomment-484431410
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if buildEnv would be smart enough to pick this man up as an output though.

If I understood how `buildEnv` works this won't work correctly:

* `extraOutputsToInstall` installs all given outputs into the environment by default (that's what this patch does)
* With `passthru` being set, `man` won't be detected as additional output. Hence users have to install man pages for weechat manually.

I think that for now it's fine to use `extraOutputsToInstall` here. In the long term we probably want to fix `buildEnv` to support extra outputs.
