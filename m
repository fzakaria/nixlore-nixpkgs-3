From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Tue, 30 Dec 2014 09:08:09 +0000
Message-ID: <909.c68340632@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-68340632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't think so, after studying the binutils sources: the `--as-needed` option only sets the `add_DT_NEEDED_for_dynamic` field, and nothing around such a field has been touched in the diff between those two tags (2.23.{1,2}). However, some related DT_NEEDED semantics has changed, e.g. https://sourceware.org/bugzilla/show_bug.cgi?id=15636.

Suggested flags: these flags seem useful to make the linking **fail**, i.e. find the (potential) problems early. It's slightly double-edged to have that as default, but likely worth it, if we provide an easy way to override it. I agree that so-libs with unresolved symbols should not be silently accepted by default. BTW, if we enforce `--no-undefined` default, then `--no-allow-shlib-undefined` seems spurious, as all dependencies were already checked.

I think the change is out for long enough for distros to have patches for any important packages, so we can create a separate branch+jobset for this. BTW, the most current version is 2.24.
