From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 15 May 2017 19:58:30 +0000
Message-ID: <24314.c301587124@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-301587124
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@therealpxc So I've just started seeing this with git annex:

```
Please make sure you have the correct access rights
and the repository exists.
fish: Unknown command 'git-receive-pack /home/sean/'
fish: git-receive-pack '/home/sean/'
      ^
fatal: Could not read from remote repository.
```

I'm surmising it's the same thing as what's going on with mosh, which makes me think it's a general issue with non interactive shells.
