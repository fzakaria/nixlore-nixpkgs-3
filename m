From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Fri, 05 May 2017 21:54:05 +0000
Message-ID: <24314.c299584691@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-299584691
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, it should be possible to cleanup the received PATH to not contain non-existing directories.

I would suggest avoiding this. Mostly for this example use case:

```
export PATH=~/.local/bin:$PATH // set by e.g. PAM
// fish launches here removes ~/.local/bin from the path
// user creates the directory in some way, either via script or manually or etc.
// the directory is not considered for PATH, despite having been explicitly specified in some configuration e.g. .pam_environment
```
