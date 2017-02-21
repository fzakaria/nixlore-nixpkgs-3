From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add trytond module dependencies
Date: Tue, 21 Feb 2017 12:40:57 +0000
Message-ID: <23038.c281333805@nixpkgs.nixlore.dev>
In-Reply-To: <23038@nixpkgs.nixlore.dev>
References: <23038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23038#issuecomment-281333805
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, not sure how the sandbox on darwin works, need to set up a few bits most probably. 

I've tried to build things on master via `nix-build python35Packages.cffi`, it's failing in a similar way there:

```
====== 197 failed, 1588 passed, 122 skipped, 4 xfailed in 396.50 seconds =======
builder for ‘/nix/store/894al50a57swq9dyzl2h6r87jqrnar05-python3.5-cffi-1.9.1.drv’ failed with exit code 1
error: build of ‘/nix/store/894al50a57swq9dyzl2h6r87jqrnar05-python3.5-cffi-1.9.1.drv’ failed
```

Running the same on top of this change gave me this result:

```
====== 197 failed, 1588 passed, 122 skipped, 4 xfailed in 367.21 seconds =======
builder for ‘/nix/store/894al50a57swq9dyzl2h6r87jqrnar05-python3.5-cffi-1.9.1.drv’ failed with exit code 1
error: build of ‘/nix/store/894al50a57swq9dyzl2h6r87jqrnar05-python3.5-cffi-1.9.1.drv’ failed
```

My assumption is that the change in this PR did not really affect it. The build with python 2.7 just went fine on darwin.
