From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 04 Nov 2017 03:06:47 +0000
Message-ID: <31150.c341867606@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341867606
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier 

It is compiling much further now, but I've hit this:

```
Building build.rs (security-framework-sys)                      
error: native frameworks are only available on macOS targets    

error: aborting due to previous error
```

I don't think it should try to compile this one, even though it is actually included in `Cargo.lock` (but it is a MacOS only crate).
