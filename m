From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Sat, 02 May 2020 03:37:01 +0000
Message-ID: <86496.c622662655@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-622662655
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Yes, I have compiled `cachix` successfully by disabling the tests (for 3 packages in total IIRC), and it simply doesn't work:
```
which cachix | xargs realpath | xargs dirname | xargs dirname | cachix push bla
cachix: failed to create OS threadcachix: failed to create OS thread: Cannot allocate memory
: Cannot allocate memory
cachix: failed to create OS thread: Cannot allocate memory
cachix: failed to create OS thread: Cannot allocate memory
cachix: failed to create OS thread: Cannot allocate memory
zsh: done                which cachix | xargs realpath | xargs dirname | xargs dirname | 
zsh: segmentation fault  cachix push bla
```

The problem is not with the resident memory used, but with the virtual memory required to run an application.
