From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Wed, 01 Apr 2020 02:06:08 +0000
Message-ID: <83909.c606983789@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-606983789
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it was done by hand with the aid of grep and vim macros.  I didn't trust a script enough to do the proper thing without reviewing every point it changed anyway.  And since I wanted at least one pair of human eyes on every change I figured I might as well just process it by hand.  It took about 8 hours.  (And I didn't think that there was a handy nix lexer I could just hook into easily, and I didn't fancy writing one.)

For the record, my grep call was: `vim $(egrep '^\s*[A-Za-z0-9.]+\s*=\s*\w+://' * -Rl)`

And my macro was roughly: `/^\s*[\w.]\+\s*=\s*\w\+:\/\/<Enter>f=wi"<Esc>/\s*;\s*\(\#.*\)*<Enter>i"<Esc>`

However that macro underwent a few refinements as I found failure modes.  The following failure modes for the various versions of the macro are/were:

1. fails when the semicolon is followed by an inline comment, it puts the ending quote on the next line instead.  This was double checked for at the end, no are present to my knowledge. (Old only)
2. It quotes a trailing space if there is a space between the URL and the semicolon. This is more difficult to search for, but an attempt was made to find any examples that I missed. (Old only)
3. Does not find all unquoted URL strings.  And I'm ok with that, though I have tried to track down other types as well. (All versions)

EDIT: @bhipple thanks for the question.  It gave me an opportunity to think about failure mode 2 a little bit harder, and I was able to come up with a better way of searching for missed cases and found 6 strings that were improperly quoted.  They have been fixed with the latest force push.

EDIT2: Additionally, I am a programmer. `@a<leader>n`  My job is very important and serious `@@<leader>n`  I have very high standards for myself and my own professionalism `@@@@@@@@<leader>n`  And I contribute to open source projects during the quarantine `20@a<leader>n` using only the best and most sophisticated techniques. `<right arrow><right arrow><right arrow><right arrow><right arrow>i"<esc><mouse over and click>i"<esc>`
