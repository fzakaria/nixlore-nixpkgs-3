From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] error message honores nested dots in attribute path elements
Date: Sun, 14 Jul 2019 23:23:07 +0000
Message-ID: <39060.c511243685@nixpkgs.nixlore.dev>
In-Reply-To: <39060@nixpkgs.nixlore.dev>
References: <39060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39060#issuecomment-511243685
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in a bit of a weird state. It looks like commit 059a71a6119d0ef52948ec9e749c46bd1f9aa3d2 intended to fix this same problem. As of right now (19.03.173059.799a080ba1b (Koi)), the problem still exists, but this pull request is in conflict.

I would like some input from @grahamc, since he worked on the committed fix, and I'm not totally sure how that is intended to work.

I think the change to the current code would only need to be how we determine if we use the escaped string or the original string. Unless there is already a function to do this, we could probably use a function to check if the string contains ".", similar to this pull request.
