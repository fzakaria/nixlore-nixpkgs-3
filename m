From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Sat, 11 Apr 2020 11:46:20 +0000
Message-ID: <84139.c612401858@nixpkgs.nixlore.dev>
In-Reply-To: <84139@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#issuecomment-612401858
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu `workDir` would still work in combination with `DynamicUser=true`, as long as it's inside `/var/lib/gitlab-runner` (which is the default).
> 
> We could add an assertion asking the user to move things before switching if `workDir` doesn't currently point into a subdirectory of `/var/lib/gitlab-runner`.

What's the difference if `workDir` in `/var/lib/gitlab-runner` or `/var/lib/gitlab-runner/some/other/path`? Don't really see the point of this option in this case.

> As far as I remember `workDir` is only useful in combination with the `shell` runner, which I have no experience with. So from my point of view we can also drop the `workDir` option if nobody has a usecase for it.

I agree.
