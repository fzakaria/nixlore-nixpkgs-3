From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Sun, 24 Jan 2021 16:36:58 +0000
Message-ID: <74716.c766390925@nixpkgs.nixlore.dev>
In-Reply-To: <74716@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#issuecomment-766390925
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review! The failures on darwin say things like:
```
RuntimeError: initdb failed: b'2021-01-18 20:13:04.344 UTC [44809] FATAL:  could not create shared memory segment: Operation not permitted
```
No idea if this is easy or even possible to fix. Should I just disable this package for darwin? I now set `platforms = platforms.linux` for that package which was broken on darwin. Is that sufficient or do I need to specify it somewhere else too?
