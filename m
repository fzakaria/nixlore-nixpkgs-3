From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Wed, 07 Feb 2018 13:16:09 +0000
Message-ID: <34444.c363765378@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-363765378
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forget if it helped but I'll just note that we do use a boehmgc that is /not/ tuned for "large" heaps where IIRC "large" is definitely smaller than what we use on most evals.

https://github.com/ivmai/bdwgc/blob/b5cab5aacd263577af3502ecf068612591d27704/configure.ac#L840
https://github.com/ivmai/bdwgc/blob/master/doc/README.macros

Err nevermind this, until I look into it more (or someone else does), just wanted to mention while on the subject.
