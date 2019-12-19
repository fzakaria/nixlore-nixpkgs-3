From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Thu, 19 Dec 2019 23:15:54 +0000
Message-ID: <76063.c567719390@nixpkgs.nixlore.dev>
In-Reply-To: <76063@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#issuecomment-567719390
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: Done.
module-list.nix: Done.
Test: Done.
Default in config to avoid documentation rebuilds: Done.
Why uniq?: I added a note.

> * I don't think that we want to have the drop-in options forever. I haven't found a simple way to mark options as deprecated, but I'd mark those as deprecated (at least by noting this in the description).

I don't want the  xautolock-compatibility options to ever be more-deprecated than xautolock itself is; I want the path from xautolock -> xidlehook-with-compat-options -> xidlehook-trigger-list to be monotonically encouraging.  Also, separately, I have a lot of sympathy for people being busy & not wanting to mess with config that is working for them, & thus I wouldn't mind the xautolock-compatibility options sticking around for many years.  It's a bit weird that xautolock would leave a legacy imprint on xidlehook configuration even after it is long gone, but it doesn't seem terrible.

... Other than the seconds vs. minutes inconsistency in the threshold options.  That part is terrible.  But I feel so excited about making the path from xautolock to xidlehook as smooth as possible that I'm reluctant to introduce even the modest extra step of "Oh, now convert your notify threshold from seconds to fractional minutes (or convert your lock and kill times to seconds) so that they're all in consistent units."  It makes sense to me to defer that churn to later -- maybe along with the removal of the xautolock module after its deprecation.

(Responses to review comments are visible as separate commits here: https://github.com/chkno/nixpkgs/commits/nixos-module-xidlehook-review-responses )

Thanks!
