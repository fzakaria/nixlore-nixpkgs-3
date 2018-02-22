From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: fix build with gcc7, incl. libpqxx update
Date: Thu, 22 Feb 2018 22:42:55 +0000
Message-ID: <35125.c367848155@nixpkgs.nixlore.dev>
In-Reply-To: <35125@nixpkgs.nixlore.dev>
References: <35125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35125#issuecomment-367848155
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found myself needing this in my setup, seeing errors like this:

```
/nix/store/r8zhwq9xylxw8a823kpvqy0kfqq4g52f-nix-2.0pre5968_a6c0b773/lib/libnixstore.so: undefined reference to `__cxa_init_primary_exception@CXXABI_1.3.11'
/nix/store/r8zhwq9xylxw8a823kpvqy0kfqq4g52f-nix-2.0pre5968_a6c0b773/lib/libnixstore.so: undefined reference to `std::__exception_ptr::exception_ptr::exception_ptr(void*)@CXXABI_1.3.11'
```

Since hydra's release.nix has it building with gcc6, but nix was built w/gcc7 (according to [this](https://gcc.gnu.org/onlinedocs/libstdc++/manual/abi.html) those are symbol versions corresponding to 7.1, 7.2 and 8.0 -- presumably 7.3.0 as well).

I can't vet libpqxx's changelog but I'll give this a whirl and let you know if anything explodes :).
