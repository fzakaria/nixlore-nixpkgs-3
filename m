From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper, cc-wrapper: infer propagateDoc automatically
Date: Thu, 06 Sep 2018 13:24:41 +0000
Message-ID: <46119.c419091869@nixpkgs.nixlore.dev>
In-Reply-To: <46119@nixpkgs.nixlore.dev>
References: <46119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46119#issuecomment-419091869
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlinks are a separate issue. My problem here is that, as it turns out, `propagateDoc` values in the wrappers are inconsistent with the underlying thing they wrap (an issue I didn't even know I fixed in #44558), which is likely to just produce more instances of #43547, if not now, then eventually. The first patch of #46115 is the correct solution to this whole thing. You can apply that patch separately, which would still give no symlinks, but it's still a mass rebuild. However, it makes absolutely no sense to me not to use symlinks there, hence, I would simply merge #46115 and backport that to `staging-18.09` or whatever.

This whole issue has long run out of its allocated time, so I'm not going to change anything related unless the motivation for that is internal for a while now. Closing this, feel free to do whatever, but I think #46115 is the correct thing to do, I'm merging that to SLNOS.
