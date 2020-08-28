From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Fri, 28 Aug 2020 21:23:04 +0000
Message-ID: <72964.c683152746@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-683152746
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You mean, it would be desirable to disable the linter without showing a warning for tests outside nixpkgs
> 
> Well, the thing is, it's not a warning, it's an error.

Huh? If you instantiate the test with `skipLint = true`, you get a warning that linting is disabled, but the test runs.

> Please note though that I have a `skipLint = true;` in my VM-test snippet in `$EDITOR` and I fix errors before committing (if needed), I mainly tried to explain why this is kinda related to the removal of the perl driver).
> 
> > Or is it only the line lengths parts of the linter that are annoying?
> 
> The second thing is the quote-linting. When I do some double- vs single-quote hackery I'm not that happy if the linter asks me to switch quotes because it's "simpler" (it isn't because a contributor has to fixup a small nitpick).

Okay, so if we use a linter that doesn't complain about line lengths and doesn't suggest switching to "simpler" quotes, that'd be okay?
