From: "faho" <faho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonexistent directories in PATH
Date: Fri, 07 Jul 2017 12:57:49 +0000
Message-ID: <27195.c313673921@nixpkgs.nixlore.dev>
In-Reply-To: <27195@nixpkgs.nixlore.dev>
References: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195#issuecomment-313673921
X-GitHub-Login: faho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The warning was only recently added into fish and I'm not aware of any way to hide it.

Nope, unless your definition of "recently" stretches to 2006 :smile:. (Though they were tweaked later)

So, I'm trying to understand this. Which script is responsible for getting the paths into fish? Why does it set them unconditionally? Why wasn't this noticed before?

Because it would be easy to write:

```fish
for c in $components
    test -d "$c"; and set PATH $PATH $c
end
```

Or is the logic more complicated (some components pre- and some appended)?

It would be possible for us at fish-shell upstream to remove the warning. Personally I've never been a massive fan, but I've also never really thought about it too much, so I'd like to hear some arguments.
