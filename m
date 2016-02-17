From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gettext.sh
Date: Wed, 17 Feb 2016 16:11:45 +0000
Message-ID: <13072.c185276621@nixpkgs.nixlore.dev>
In-Reply-To: <13072@nixpkgs.nixlore.dev>
References: <13072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13072#issuecomment-185276621
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aha, I was wondering how to produce a patch with variable $out.

Do you know why gettext/expat.nix exists at all ? If it's not needed anymore then it could be removed as well. gettext.sh in that version is broken because of the makeWrapper.

Since expat has been replaced by libxml2, don't we also have to provide that dependency ? They seem to provide their own version but it might be better to use our own.
