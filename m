From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet doesn't run due to missing schema
Date: Tue, 17 Dec 2013 10:17:02 +0000
Message-ID: <1355.c30739574@nixpkgs.nixlore.dev>
In-Reply-To: <1355@nixpkgs.nixlore.dev>
References: <1355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1355#issuecomment-30739574
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the culprit is pull request #1313. strace shows that only compiled schemas are consulted and the pull request deleted those in preFixup (under the surmise of it being caches). pull request including a partial revert follows shortly.
