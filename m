From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: reload on config change
Date: Mon, 02 Dec 2019 21:24:35 +0000
Message-ID: <74379.c560587384@nixpkgs.nixlore.dev>
In-Reply-To: <74379@nixpkgs.nixlore.dev>
References: <74379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74379#issuecomment-560587384
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, writing to `/etc` will probably not work.

We could do some `libredirect` hackery to point the lock file elsewhere, but this really should be fixed properly upstream - `gitlab-runner` doesn't really play nice with CasC in general…

I left feedback upstream at https://gitlab.com/gitlab-org/gitlab-runner/issues/4876#note_253544148.

If somebody would be up to do a MR implementing https://gitlab.com/gitlab-org/gitlab-runner/issues/5024, we could fetchpatch and apply to gitlab-runner until it's merged…
