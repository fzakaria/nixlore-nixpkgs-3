From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-with-plugins: fix ibus-setup
Date: Fri, 10 Nov 2017 20:00:40 +0000
Message-ID: <31458.c343571616@nixpkgs.nixlore.dev>
In-Reply-To: <31458@nixpkgs.nixlore.dev>
References: <31458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31458#issuecomment-343571616
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko 

> The problem is not that Python 3 is pulled into system closure, it's already likely there. The problem is that python3.buildEnv specifically causes dev paths to be pulled in.

Ah, from @edolstra's original commit message (in af44f99dca62abc5d569cb824a64f766e308d419), it looks like you're correct:

> ibus: Move ibus-setup to .dev
> This removes python3.buildEnv from the runtime closure.

Gimme a sec to see what you're closure looks like...
