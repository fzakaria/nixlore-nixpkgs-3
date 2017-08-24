From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix zsh completions
Date: Thu, 24 Aug 2017 19:44:38 +0000
Message-ID: <28550.c324737268@nixpkgs.nixlore.dev>
In-Reply-To: <28550@nixpkgs.nixlore.dev>
References: <28550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28550#issuecomment-324737268
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash your commits into one single commit.
That should be:
`git rebase --interactive HEAD~9`
then replace `pick` with `s`, starting with the second commit:

`pick foo
 s      bar
[...]
 s      foo
`
Save+Close and edit the message, save again.
Check again using `git log`, then use `git push --force`
