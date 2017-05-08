From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Mon, 08 May 2017 17:36:22 +0000
Message-ID: <25483.c299935755@nixpkgs.nixlore.dev>
In-Reply-To: <25483@nixpkgs.nixlore.dev>
References: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483#issuecomment-299935755
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh what you suggest will not work, because MANPATH is not automatically set within nix-shells. I mentioned this briefly in the issue description but it is not part of the actual issue.

If you try it you'll see

```bash
$ nix-shell -p tmux tmux.man man less --pure

[nix-shell:~]$ man tmux
No manual entry for tmux
```
