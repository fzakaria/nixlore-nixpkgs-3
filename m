From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: enable DIG_SIGCHASE (fix #10728)
Date: Sun, 19 Feb 2017 10:46:39 +0000
Message-ID: <22989.c280910744@nixpkgs.nixlore.dev>
In-Reply-To: <22989@nixpkgs.nixlore.dev>
References: <22989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22989#issuecomment-280910744
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be set before `./configure`, so just:
```
  STD_CDEFINES = [ "-DDIG_SIGCHASE=1" ];
```
instead of `postConfigure` should do the job.
