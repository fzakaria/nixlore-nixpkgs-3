From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable webrender
Date: Sun, 10 Dec 2017 12:10:26 +0000
Message-ID: <32515.c350543891@nixpkgs.nixlore.dev>
In-Reply-To: <32515@nixpkgs.nixlore.dev>
References: <32515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32515#issuecomment-350543891
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current state of the PR, you need to enable both options and then WebRender works.

I don't really know anything about firefox's build system, I just wanted to try out WebRender. 😄
But looking through `old-configure`, I believe that the content sandbox is now enabled by default: `MOZ_SANDBOX` defaults to 1, and on x86/x86_64 linux they just copy the value to `MOZ_CONTENT_SANDBOX`.  So the configure flag is probably not necessary.

I'll merge this PR tomorrow if there are no further issues.
