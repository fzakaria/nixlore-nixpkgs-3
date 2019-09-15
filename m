From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab service doesn't work on 19.09 if deployed by NixOps
Date: Sun, 15 Sep 2019 17:16:34 +0000
Message-ID: <68841.c531583165@nixpkgs.nixlore.dev>
In-Reply-To: <68841@nixpkgs.nixlore.dev>
References: <68841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68841#issuecomment-531583165
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seem the closure that were missing is from the old configuration. I also found some other closures that were missing. But I think all of them shouldn't be there. It's the content of `/var/gitlab/state/config` that still points to these.

So at the moment it seems to me the problem is, that the gitlab service has problems migrating from a 19.03 configuration to a 19.09 configuration.
