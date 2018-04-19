From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rw: init at 1.0
Date: Thu, 19 Apr 2018 15:33:41 +0000
Message-ID: <39150.c382780731@nixpkgs.nixlore.dev>
In-Reply-To: <39150@nixpkgs.nixlore.dev>
References: <39150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39150#issuecomment-382780731
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer yes, lots, but it's pretty hard, and parts of it are fundamentally impure because they're an unstable interface to a changing kernel.

Basically, libSystem comprises (among many others):

- Libc (libsystem_c.dylib)
- Xnu's libsystem_kernel.dylib

And Libc is the thing we could conceivably make pure, if we could avoid relying on specifics of libsystem_kernel.dylib. Having said that, the Libc build is a bit of a monster, and I've put some work into it in the past, but even with the native xcodebuild it's pretty tricky.

There's another intermediate "solution" here, which is that the libSystem.dylib we have right now that only reexports symbols doesn't have to limit itself to only reexporting symbols, and could actually contain a nontrivial implementation of functions not reexported, like `clock_gettime`. But having said that, I'd be wary of getting into the business of writing and maintaining our own libc functions 😄
