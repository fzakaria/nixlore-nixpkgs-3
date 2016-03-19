From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set a default value for MAIL in environment.variables
Date: Sat, 19 Mar 2016 18:40:32 +0000
Message-ID: <14051.c198764307@nixpkgs.nixlore.dev>
In-Reply-To: <14051@nixpkgs.nixlore.dev>
References: <14051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14051#issuecomment-198764307
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, defaulting to a non-standard location is a bad idea for `mutt`, IMHO, and I'd be in favor of removing that bit from the build expression. (Pinging @the-kenny for his opinion.) I think it's more intuitive to have our `mutt` use the standard location of the mail spool, and then people with a non-standard use-case can configure `$MAIL` to override it rather than the other way round.
