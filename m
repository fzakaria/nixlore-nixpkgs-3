From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Sun, 14 Oct 2018 03:10:08 +0000
Message-ID: <42075.c429592822@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-429592822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Hmm I thought it was enabled, even by default, but now I'm not so sure anymore. I originally interpreted the `Requires Linux version >= 3.19 built with CONFIG_USER_NS` error as just being a false assumption based on the first error by the program.

But now I'm also confused even more, because in [the man page on user namespaces](http://man7.org/linux/man-pages/man7/user_namespaces.7.html) they clearly mention that they can be nested up to 32 levels deep. I guess `chrootenv doesn't stack!` doesn't have much to do with user namespaces maybe? Not sure what `stack` means in this context if not nesting.
