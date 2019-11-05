From: "nkpart" <nkpart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstrace: init at 0.4.3.2
Date: Tue, 05 Nov 2019 03:49:21 +0000
Message-ID: <72747.c549651459@nixpkgs.nixlore.dev>
In-Reply-To: <72747@nixpkgs.nixlore.dev>
References: <72747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72747#issuecomment-549651459
X-GitHub-Login: nkpart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I had a play with getting this to build on Darwin. I was able to progress past the GCC flags by either using `gccStdenv` or a conditional in the `CXXFLAGS`. However I got stuck further on with this error:

```
error: 'pthread_spinlock_t' does not name a type; did you mean 'pthread_rwlock_t'
```

Mac doesn't have pthread_spinlock_t , so I think this package will just never build on Darwin and it should be flagged off in platforms.
