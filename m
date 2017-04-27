From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When fish is login shell `env: command not found` is printed on login
Date: Thu, 27 Apr 2017 22:23:48 +0000
Message-ID: <25141.c297855773@nixpkgs.nixlore.dev>
In-Reply-To: <25141@nixpkgs.nixlore.dev>
References: <25141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25141#issuecomment-297855773
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see where the problem is now.

`PATH DEFAULT=${HOME}/.local/bin:${PATH}` in `.pam_environment` seems to be the cause for some weird reason. This is something I imported from my old arch system.

I guess I can call this "solved", though it would be nice if `fenv` stuff didn’t assume that `PATH` components set before login shell is invoked are meaningless.
