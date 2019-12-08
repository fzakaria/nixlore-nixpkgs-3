From: "fmpwizard" <fmpwizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: do not replace path to zoneinfo.zip and mime.types
Date: Sun, 08 Dec 2019 02:50:09 +0000
Message-ID: <75013.c562907183@nixpkgs.nixlore.dev>
In-Reply-To: <75013@nixpkgs.nixlore.dev>
References: <75013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75013#issuecomment-562907183
X-GitHub-Login: fmpwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit great idea, I added a new commit. I tried to test this locally by running

    nix-env -i go -f .

(at the root of this repo)

but I get this error:

```
--- FAIL: TestChown (0.00s)
        os_unix_test.go:51: gid: 100
        os_unix_test.go:63: groups:  [65534 100]
        os_unix_test.go:66: chown /tmp/_Go_TestChown141509686 -1 65534: chown /tmp/_Go_TestChown141509686: invalid argument
FAIL

```

I'm on Fedora 30 5.3.14-200.fc30.x86_64 

Thanks!
