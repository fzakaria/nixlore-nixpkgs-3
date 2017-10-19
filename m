From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libabc: add new libabc package
Date: Thu, 19 Oct 2017 17:29:43 +0000
Message-ID: <30566.c337979703@nixpkgs.nixlore.dev>
In-Reply-To: <30566@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566#issuecomment-337979703
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, my preference would be for the original form for the following reasons:

  1. Your proposed change would involve changing the name of an existing package, which could have unintended consequences beyond the scope of just this repository.
  2. The needs for the library or for the executable are separate and distinct.  For my purposes, I do not use the abc-verifier package, but I do need to link to the library.  This is akin to Redhat's practice of creating "foo-devel" packages.
  3. The description in your form should probably be "A tool and library for ...".
  4. Your form would remove thoughtpolice as a maintainer.
  5. I'm not sure why you disabled `enableParallelBuilding`.
  6. Your form also makes a change to always generate a shared library version instead of the static library.  My need is (slightly) better served by the static library version, and since there didn't seem to be anyone else using this :smiling_imp: I didn't invest the time to diagnose and enable building both versions.

While my preference is still for the original, divided form, I would be amenable to updates if you are strongly disposed to a version of your combined form (although I would like to hear from @thoughtpolice on this as well).
