From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql parallel builds fail on Darwin
Date: Wed, 28 Nov 2018 02:09:21 +0000
Message-ID: <51093.c442291514@nixpkgs.nixlore.dev>
In-Reply-To: <51093@nixpkgs.nixlore.dev>
References: <51093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51093#issuecomment-442291514
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame I think that's indeed what's happening. Starting in 9.1.0 (postgres/postgres@19e231bb) this is in the postgres codebase:

```
./src/interfaces/ecpg/compatlib/Makefile:       $(MAKE) -C $(top_builddir)/src/interfaces/ecpg/pgtypeslib all
./src/interfaces/ecpg/ecpglib/Makefile: $(MAKE) -C $(top_builddir)/src/interfaces/ecpg/pgtypeslib all
```

If both of these end up happening in parallel then they would race over libpgtypes.a. Can you pass this back to upstream? I can't easily reply to the existing thread...
