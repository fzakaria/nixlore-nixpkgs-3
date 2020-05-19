From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch p7zip to actively maintained fork
Date: Tue, 19 May 2020 14:31:36 +0000
Message-ID: <88147.c630858599@nixpkgs.nixlore.dev>
In-Reply-To: <88147@nixpkgs.nixlore.dev>
References: <88147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88147#issuecomment-630858599
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's [a diff between the latest release of p7zip and this fork](https://gist.github.com/emilazy/90cc13ad4175f79f098bf5f606649181), excluding the new bundled libraries (`C/{fast-lzma2,lz4,zstd,zstdmt}`), if anyone would like to take a look. I haven't pored over it in detail, but some notes:

* This fork is linked from the [7-Zip site](https://www.7-zip.org/links.html), so it's probably a reasonable canonical choice.

* The bulk of the changes seem to be feature and documentation additions rather than refactors or security fixes.

* It seems that the repository has commits identified as fixing CVE-2016-9296 and CVE-2018-5996, but nothing clearly marked for other vulnerabilities we have patches for. We should make sure it incorporates fixes for these before switching to it as a presumed-secure upstream; we can't stay on top of fixing and patching every single vulnerability that comes up ourselves, so having the known CVE patches incorporated seems like a reasonable baseline expectation.

* The README doesn't mention the non-free licensing of the RAR code. Not really a big deal since this is a mess upstream too, just noting it.

* I feel like the really big task in keeping p7zip updated will be keeping it up to date with 7-Zip upstream, which I assume it shares a lot of code with. It's not clear if there's been much thought put into that here; there have been 10 upstream 7-Zip releases since the last p7zip release so there's probably a significant amount of divergence already (3 years of work, probably including a lot of security fixes, compared to the ~month this fork has existed). Discussion in [the thread about p7zip's fate](https://sourceforge.net/p/p7zip/discussion/383043/thread/fa143cf2/) seems to imply that the divergence is significant enough that it might be better to base a new p7zip on 7-Zip proper rather than the existing port.

Sorry for the negativity; these aren't intended to block this, just note down the concerns I'd have before committing to a fork. It would be great if we had a secure, updated p7zip package, since a lot of people are used to the interface, it has wide format support, and some software uses it internally. But from having skimmed over the code a bit and seen the existing vulnerabilities I know it'll be a big task to keep it updated and free of holes, and I think we should apply due diligence here given the liability it's been. I'd feel more comfortable re-enabling it once it's removed from builds (see e.g. #87837) and runtime dependencies where possible to reduce the general exposure.
