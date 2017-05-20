From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix typo in manual about options without defaults
Date: Sat, 20 May 2017 11:37:34 +0000
Message-ID: <25934.c302867799@nixpkgs.nixlore.dev>
In-Reply-To: <25934@nixpkgs.nixlore.dev>
References: <25934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25934#issuecomment-302867799
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm OK, let me first understand what really happens.

For terminology, from the manual:

> Thus a module can *declare* options that can be used by other modules, and conversely can *define* options provided by other modules in its own implementation.

So *declare* means to `mkOption`, and *define* means to set that option to something, right?

Do I understand correctly that if you _declare_ an option without `default`, but don't *define* it to have a certain value, and then some code evaluates the option from `config`, that is when you get an error?

Or is the behaviour that it fails independent of whether some code evaluates the option?

CC @thatdocslady from the original wording.
