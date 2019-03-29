From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Fri, 29 Mar 2019 16:17:10 +0000
Message-ID: <57677.c478058942@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-478058942
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puckipedia we also can't just mkdir -p /run/postgresql in hydra's `preCheck`, as the sandbox doesn't allow to write to `/run`.

We however might be able to tweak hydra's `tests/` to pass `-k /tmp` when instructing postgresql commands, didn't check.
