From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: support "git@server:repo" URLs
Date: Sun, 18 Jun 2017 13:34:47 +0000
Message-ID: <26695.c309278074@nixpkgs.nixlore.dev>
In-Reply-To: <26695@nixpkgs.nixlore.dev>
References: <26695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26695#issuecomment-309278074
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's irrelevant to fetchgit, but not to the server that does the hosting. ```git://server/repo``` should hit the git-daemon (port 9418) whereas ```git@server:repo``` should hit ssh.

I guess there are ways to write the URL to make it work with the current code, but I think the form I'm adding support for here is quite common with gitolite setups.
