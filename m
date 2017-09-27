From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reconsider exporting LD, AS, STRIP etc. in non-cross builds
Date: Wed, 27 Sep 2017 18:02:33 +0000
Message-ID: <29846.c332606334@nixpkgs.nixlore.dev>
In-Reply-To: <29846@nixpkgs.nixlore.dev>
References: <29846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29846#issuecomment-332606334
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👎 on reverting this a day before releasing, that will block us from releasing for a few days.

I definitely think this can be in a release and changed afterwards, I'd personally call this an internal implementation detail prone to change and not something we have to stick for forever. It would be nice to mention it in the release notes but definitely something we can change again.

Apart from that as far as I am aware all issues caused by this have been fixed by now and otherwise would only occur with cross builds which is specifically something I'd say we don't want.. IMHO we should keep the environment and configuration of cross builds as close to the non-cross builds as possible. OTOH we might want to investigate if a cleaner implementation of this is possible somehow.
