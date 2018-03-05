From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Mon, 05 Mar 2018 15:55:26 +0000
Message-ID: <35395.c370465197@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-370465197
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you actually mean evaluation time, or build time? https://github.com/NixOS/nixpkgs/pull/32062 is a build time check.

Note BTW that build-time configuration file checks often break if they refer to directories or users that don't exist yet. E.g. `httpd -t` fails if the user account mentioned in `User` doesn't exist yet.
