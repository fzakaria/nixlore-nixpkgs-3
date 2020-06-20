From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Sat, 20 Jun 2020 01:46:28 +0000
Message-ID: <88928.c646918598@nixpkgs.nixlore.dev>
In-Reply-To: <88928@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#issuecomment-646918598
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acieri Oops, in the first point I wrote `rebase` but I meant `reset`, sorry. Try this:

- `git rebase -i HEAD~6` (this time for real), a text editor will open
- at the top of the file, delete the lines of the other 4 commits, save and exit.
- `git push --force origin`

@deluan Hi, I don't think it will work just like that: npm will probably try to access the internet and Nix forbids that (it would not be reproducible). If I'm right a solution would be to add `node_modules` to the release tarball. This is what gitea does, which was in a similar [situation](https://github.com/go-gitea/gitea/issues/10253).
