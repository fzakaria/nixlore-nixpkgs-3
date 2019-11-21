From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Thu, 21 Nov 2019 16:27:46 +0000
Message-ID: <73810.c557163270@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-557163270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the underlying failure, is that isExecutable() returns false on the shared libraries, thus skips editing their rpaths
