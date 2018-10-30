From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Tue, 30 Oct 2018 10:49:47 +0000
Message-ID: <49385.c434254163@nixpkgs.nixlore.dev>
In-Reply-To: <49385@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#issuecomment-434254163
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per GITLAB_SHELL_VERSION in the latest gitlab releases it should be 8.3.3

Oops, seems I accidentally looked at the master branch. Should I change this PR to include only the patch? Or just let it sit here until the next release the 22.?

GitLab will break for existing users after upgrading and garbage collecting, since `/var/gitlab/state/home/.ssh/authorized_keys` is not regenerated. Is there a place to inform users of this, or should we fix it for them with `ExecStarPre=` in the unit? Not a big fan of the latter, because it's not clear how long such a thing should persist.
