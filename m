From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: fix build with gcc6
Date: Wed, 30 Aug 2017 16:05:31 +0000
Message-ID: <28748.c326039144@nixpkgs.nixlore.dev>
In-Reply-To: <28748@nixpkgs.nixlore.dev>
References: <28748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28748#issuecomment-326039144
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `glibc` from buildInputs seems to do the trick regarding the `#include_next` problems during configure.  About halfway through the compilation at this point :).

Possibly related: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=70129

EDIT: Yep, dropping glibc from buildInputs fixes w/gcc6.
