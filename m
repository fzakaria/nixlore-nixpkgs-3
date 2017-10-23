From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd user services shouldn't run as root and other "non-interactive" users
Date: Mon, 23 Oct 2017 10:53:47 +0000
Message-ID: <30712.c338622140@nixpkgs.nixlore.dev>
In-Reply-To: <30712@nixpkgs.nixlore.dev>
References: <30712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30712#issuecomment-338622140
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "non-interactive" I meant "not a human doing general purpose stuff". I'm not sure if having ```ssh-agent``` running as root has its uses but keybase/kbfs definitely shouldn't be running.

In any case, this PR doesn't change anything about the definition of root - it only disables the 3 mentioned user units for root.
