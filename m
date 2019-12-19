From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: Remove fetcher
Date: Thu, 19 Dec 2019 04:36:44 +0000
Message-ID: <73406.c567328708@nixpkgs.nixlore.dev>
In-Reply-To: <73406@nixpkgs.nixlore.dev>
References: <73406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73406#issuecomment-567328708
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go internally uses git for fetching. There are two ways to make it work with private repos:

One way (most convenient) to make it work with private repo is to add this to the `~/.gitconfig` configuration:
```ini
[url "ssh://git@github.com/"]
        insteadOf = https://github.com/
```

Then it will fall back to ssh and be able to access all private repos.

(this is also how `fetchgitPrivate` was working by passing ssh-agent socket)

Another way is to create `.netrc` file (I see that's what fetchFromGithub supports now) but it requires to generate a token and it is not as straight forward.
