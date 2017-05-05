From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Fri, 05 May 2017 18:19:09 +0000
Message-ID: <24314.c299538530@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-299538530
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is valid to have them, but fish will trigger a warning when adding them:
```
set -x PATH /asdasd $PATH
set: Warning: path component /asdasd may not be valid in PATH.
set: No such file or directory
```
Not sure how to fix these, hiding warnings seems like a bad idea.
