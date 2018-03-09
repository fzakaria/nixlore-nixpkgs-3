From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install doesn't appear to idempotently set passwords
Date: Fri, 09 Mar 2018 13:59:45 +0000
Message-ID: <36493.c371819485@nixpkgs.nixlore.dev>
In-Reply-To: <36493@nixpkgs.nixlore.dev>
References: <36493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36493#issuecomment-371819485
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected behaviour:

>If the option users.mutableUsers is true, the password defined in one of the three options will only be set when the user is created for the first time.

Set users.mutableUsers to false if you want idempotency.

>Another major problem is the fact that running nixos-install each time results in reinstalling everything

This is a known bug in the installer #27307 which should be fixed by #34636.
