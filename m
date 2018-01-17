From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Wed, 17 Jan 2018 10:14:29 +0000
Message-ID: <33975.c358258627@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#issuecomment-358258627
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on macOS but failed on NixOS:
```
...
   Compiling rayon v0.8.2
   Compiling serde_derive_internals v0.16.0
   Compiling walkdir v0.1.8
   Compiling miow v0.1.5
   Compiling ws v0.7.3
   Compiling hyper v0.10.13
error: failed to acquire jobserver token

Caused by:
  Resource temporarily unavailable (os error 11)
builder for ‘/nix/store/6k94frs8fwk4cczdmnscy6zsfjvy9d7h-gutenberg-0.2.2.drv’ failed with exit code 101
error: build of ‘/nix/store/6k94frs8fwk4cczdmnscy6zsfjvy9d7h-gutenberg-0.2.2.drv’ failed
```

Seems related to https://github.com/rust-lang/rust/issues/46981.
