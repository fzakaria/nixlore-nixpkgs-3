From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Tue, 26 Jul 2016 21:36:25 +0000
Message-ID: <16570.c235413184@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-235413184
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this just now.

@obadz: My output:

```
$ cat .git/HEAD
ref: refs/heads/tmp-unstable     # this is just a temp branch as a snapshot on master, points at 6f893694401fa3048eed94c865ed3f0038deac44

$ grep "$(cat .git/HEAD | cut -f 2- -d \  )" .git/packed-refs
6f893694401fa3048eed94c865ed3f0038deac44 refs/heads/tmp-unstable
```

Let me know if there is some more I can dig out from my git clone. I have preserved copy of it.
