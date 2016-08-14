From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glibc-2.24 available upstream
Date: Sun, 14 Aug 2016 23:09:10 +0000
Message-ID: <17662.c239703645@nixpkgs.nixlore.dev>
In-Reply-To: <17662@nixpkgs.nixlore.dev>
References: <17662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17662#issuecomment-239703645
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't about to say anything, but seeing how you're already did gcc 4.9.4 (Thanks!) and are now doing glibc, I'd be more worried about gcc 5.3. Unlike branch 4 and 4.9 specifically which still receives backported patches, GCC has stopped issuing tertiary releases in branch 5 and will not backport fixes withing branch 5 (https://gcc.gnu.org/develop.html).

That is, there won't be 5.3.1.

Already, multiple security issues were identified and corrected in 5.4 ( CVE-2016-2226 CVE-2016-4488 CVE-2016-4489 CVE-2016-4490 ...) and are not mentioned in the release logs or are searchable in bugzilla in fear of being exploited by blackhats ( compare https://gcc.gnu.org/bugzilla/buglist.cgi?bug_status=RESOLVED&query_format=advanced&resolution=FIXED&target_milestone=5.4&order=changeddate%20DESC%2Cbug_status%2Cpriority%2Cassigned_to%2Cbug_id&query_based_on= versus https://gcc.gnu.org/bugzilla/show_bug.cgi?id=69687 ).

Anyhow, I won't open a separate issue over this since the people who need to know about it, probably already do. But since you're already putting in the effort...

And again, thanks for 4.9.4 :P
