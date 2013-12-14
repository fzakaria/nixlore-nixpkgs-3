From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MPV: new package
Date: Sat, 14 Dec 2013 13:37:02 +0000
Message-ID: <1381.c30570777@nixpkgs.nixlore.dev>
In-Reply-To: <1381@nixpkgs.nixlore.dev>
References: <1381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1381#issuecomment-30570777
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I saw on IRC that you wondered why postInstall wasn't run. It's because you have overridden installPhase. The default installPhase runs preInstall, does the default install action, and then runs postInstall. When you set installPhase yourself you must handle pre/post actions yourself. So just merge postInstall into installPhase.

Can you do a git rebase --interactive and squash all commits into just one commit (and then force push)? That would give a more easy to read history.
