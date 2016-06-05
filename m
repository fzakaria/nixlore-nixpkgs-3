From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sun, 05 Jun 2016 01:04:43 +0000
Message-ID: <4004.c223787018@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-223787018
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue.  For other people who have this same issue, you can work around it by using HTTP auth (i.e. `https://${username}:${password}@github.com/your-name/your-project.git`).  The following link explains how to deal with two-factor authentication:
- [Cloning with HTTPS URLs ](https://help.github.com/articles/which-remote-url-should-i-use/#cloning-with-https-urls-recommended)

Needless to say, do not actually save your `username` and `password` in the Nix expression.  Provide them on the command line via `--arg` or something similar and use them to template the URL.
