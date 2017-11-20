From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to enable enableOfficialBranding on Firefox?
Date: Mon, 20 Nov 2017 22:40:18 +0000
Message-ID: <31843.c345855810@nixpkgs.nixlore.dev>
In-Reply-To: <31843@nixpkgs.nixlore.dev>
References: <31843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-345855810
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> have a disavowed derivation that just patches it to swap in the illegal logo
>I am not sure using copyrighted/trademarked material that way is permissible any more than using it directly.

It all depends on the specific license. 

Copyright-wise you can get the logos from Mozilla website under a CC
license, which allows private modifications. Trademark-wise, Mozilla has
requirements about the public display and distribution of material with
these logos. Well, I guess misleading users into accidentally locally
recombining the official logos with something is at least impolite to
your users, and probably would lead to well-founded protests from
Mozilla. 

As Mozilla claims to allow arbitrary private modification and only
control public distribution of the branded builds, it is likely that 
a script that has to be obtained from its own repo and that asks to
specify the source of logos explicitly will not be violating anything,
as Mozilla did not want to write a forbid-everything license.

But, anyway: if you want official branding, why not use firefox-bin 
which is produced by patching the library paths into the official
Mozilla binary releases?

>We can either follow Debianʼs precedent and use the official branding, or, if we want to be 100% sure, contact Mozilla. 

Debian discussed their build system and patching/backporting practices
with Mozilla. In details. The first time they actually didn't reach 
complete agreement and called their build Iceweasel (Debian backports
patches, so their browser doesn't correspond to any version released by
Mozilla).
