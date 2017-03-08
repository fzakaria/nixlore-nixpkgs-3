From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Don't remove the old paths yet as that can create migration pain
Date: Wed, 08 Mar 2017 15:21:15 +0000
Message-ID: <23641.c285070008@nixpkgs.nixlore.dev>
In-Reply-To: <23641@nixpkgs.nixlore.dev>
References: <23641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23641#issuecomment-285070008
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I think the _initial_ issue experienced by @bsoudan had to do with the changes introduced prior to my own wrapper work that made the activation script more atomic using tmpfs. Then I believe @qknight and @resOnAtOr reporting in #19862, upgrading from 16.09 to master, experienced a _similar_ migration issue to @bsoudan as a result of my own changes in the security wrappers activation script that removes the old wrapper dirs.

So, I believe this solves the migration problem from 16.09 to 17.03 with my setcap wrapper changes, but it doesn't resolve @bsoudan's original problem which I think was separate (though, similar in character) to the issue introduced by my own work.

I tested this on my EC2 instance by switching to a 16.09 system. Logging out. I checked all the wrappers pointed to the path setup by a 16.09 system, switched the config to my branch, checked I could use `sudo`, `su`, `ping`, etc. and that their paths were pointing at the 16.09  wrapper path. I then logged out, logged back in and verified that the new wrapper path was in my `$PATH` and all of the wrappers I used were pointing to the ones contained in that path.
