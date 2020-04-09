From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nginx master process as root no longer works correctly
Date: Thu, 09 Apr 2020 16:01:11 +0000
Message-ID: <84391.c611608674@nixpkgs.nixlore.dev>
In-Reply-To: <84391@nixpkgs.nixlore.dev>
References: <84391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84391#issuecomment-611608674
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I think your suggestion is good, I will try it today for our setup and report back.

If it works, then I agree that it is sufficient to document your approach in the release notes (and perhaps as a description in one of the config options (probably the one for `.user` is best).

On my use case, it is:

* being able to configure nginx the same way it was running on 19.09 for smoother migration, also so that
* one can upgrade to 20.03 already before fixing all the other things one's nginx uses that may rely on the master running as root
