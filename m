From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv5tel-linux bootstrap tarball SIGILLs
Date: Tue, 06 Mar 2018 18:01:39 +0000
Message-ID: <17988.c370871883@nixpkgs.nixlore.dev>
In-Reply-To: <17988@nixpkgs.nixlore.dev>
References: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988#issuecomment-370871883
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory there could be something that fixed it by accident.

I tried to debug the coredump at some point but the crash made no sense to me. My guess would be something to do with Musl on ARMv5, either with atomics or TLS, given that around that time the bootstrap tarball switched from using glibc to musl and that the binary works fine on v6 and v7 hardware...
