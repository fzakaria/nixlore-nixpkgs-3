From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easier detection of mass rebuilds
Date: Tue, 23 May 2017 10:33:20 +0000
Message-ID: <19045.c303358619@nixpkgs.nixlore.dev>
In-Reply-To: <19045@nixpkgs.nixlore.dev>
References: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045#issuecomment-303358619
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I planned integrating this into our travis.  In particular, I'd like to avoid travis attempting mass rebuilds by making nox-review (or similar) conditional on this check.  I'd probably also replace or amend nox-review to use the same package list (so it will e.g. work with haskell stuff as well).

I suppose the bot could just read the travis result and post a comment and/or add a label.  (But no experience with these on my side.)  It could also remain without a bot, just as another way of failing the travis checks.
