From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Sat, 22 Jun 2019 11:26:35 +0000
Message-ID: <54925.c504657320@nixpkgs.nixlore.dev>
In-Reply-To: <54925@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#issuecomment-504657320
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got rootless to work on my system. The two things I needed to do was:

1. Add subuids and subgids to my user via:

```
subUidRanges = [{ startUid = 100000; count = 65536; }];
subGidRanges = [{ startGid = 100000; count = 65536; }];
```
2. Install `slirp4netns`
