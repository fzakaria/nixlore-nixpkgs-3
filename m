From: "RumataEstor" <RumataEstor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Provide rustc-1.0.0-beta as the default rust package
Date: Thu, 16 Apr 2015 03:46:03 +0000
Message-ID: <7330.c93630819@nixpkgs.nixlore.dev>
In-Reply-To: <7330@nixpkgs.nixlore.dev>
References: <7330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7330#issuecomment-93630819
X-GitHub-Login: RumataEstor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, was too busy on work.

I did remove alphas.

I took a look on the patch and and it seems like it might be needed to ensure that produced binaries don't depend on the environment they are run at. We definitely want the binaries to depend on the environment they were built against, not the one they are run in.

Therefore I don't think it is safe to remove that patch.
