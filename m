From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Mon, 07 Dec 2015 09:27:31 +0000
Message-ID: <11484.c162460254@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-162460254
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, an attempt to solve the mount ordering. How do you solve this:

```
mount somedev /foo
mount /foo/image /bar
mount --bind /bar/somedir /foo
```

Actual dependencies:

```
/foo -> /bar/somedir -> /bar -> /foo/image -> /foo -> foodev
```

There's a cycle there, I don't think toposort can solve it, because it is not expressive enough. Am I wrong?

It's not an easy problem.
