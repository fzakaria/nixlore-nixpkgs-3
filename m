From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup-hangul in ibus-hangul not working
Date: Wed, 23 Aug 2017 21:39:08 +0000
Message-ID: <27619.c324470136@nixpkgs.nixlore.dev>
In-Reply-To: <27619@nixpkgs.nixlore.dev>
References: <27619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27619#issuecomment-324470136
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems more deep than I thought. The bug is two-fold:

* `setup.py` script is not patched as needed for Python scripts;
* `pygobject3` should be propagated from `ibus`. However, only its `.dev` output is propagated, so it's not added as a Python library.

I can fix the first one but not sure what to do about the second -- maybe we should change behaviour of this propagation in some way. @FRidh?
