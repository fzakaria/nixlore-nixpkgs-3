From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Sun, 24 May 2020 21:59:13 +0000
Message-ID: <88213.c633306842@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-633306842
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's `libasan.so.5.0.0`'s RPATH:

```
/nix/store/9m3clinl5kksvx5vl0y1hsqhjf6wga4v-glibc-2.30-x86_64-unknown-linux-gnu/lib
/nix/store/gfdvnjl2phb0dl2nqrfm33wxcxb2qkrr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64
/nix/store/gfdvnjl2phb0dl2nqrfm33wxcxb2qkrr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib
/nix/store/c5jcqksk0gybrxr759bxpsrd1xy8vh7x-swift-corefoundation/Library/Frameworks
```

Other than glibc, I don't think any of those need to be there: `x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib` (and lib64, which is just a symlink to lib) only contain static libraries, and CoreFoundation is a complete WTF.
