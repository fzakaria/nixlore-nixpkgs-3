From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab does not pass gitlab:check
Date: Tue, 18 Dec 2018 11:36:06 +0000
Message-ID: <51982.c448191236@nixpkgs.nixlore.dev>
In-Reply-To: <51982@nixpkgs.nixlore.dev>
References: <51982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51982#issuecomment-448191236
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been mostly able to reproduce this, but not seeing any errors in the form of "wrong or missing hooks". 

Hooks on my system is a symlink to the nix store, so I guess this is a case similar to `authorized_keys` where upgrading and garbage collection leads to a dead symlink. Can you check your `/var/gitlab/state/repositories` directory?

The uploads permissions seems easy to fix, same with upgrading Redis and Ruby. Init scripts we don't have AFAIK, unless it refers to the systemd unit and the pre-start script?

I get an additional error, not sure what the "default" SSH configuration is:
```
Git user has default SSH configuration? ... no
  Try fixing it:
  mkdir ~/gitlab-check-backup-1545132645
  sudo mv /var/gitlab/state/home/.ssh/authorized_keys.bak2 ~/gitlab-check-backup-1545132645
  sudo mv /var/gitlab/state/home/.ssh/authorized_keys.bak ~/gitlab-check-backup-1545132645
  For more information see:
  doc/ssh/README.md in section "SSH on the GitLab server"
```
