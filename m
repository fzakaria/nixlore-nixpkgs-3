From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Tue, 15 Jan 2019 10:38:16 +0000
Message-ID: <53946.c454345852@nixpkgs.nixlore.dev>
In-Reply-To: <53946@nixpkgs.nixlore.dev>
References: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946#issuecomment-454345852
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the shim entirely, better to just fix the few packages which fails (close to complete list at #53716, I count 7 remaining failures). 

Not sure if the patch is important (though it's upstream, so probably won't hurt). The main motivation from upstream:
> Switch back to syscall() for the *xattr system calls.  The current
mechanism of forwarding those calls to glibc breaks libraries like
libfakeroot (fakeroot) and libasan (the gcc address sanitizer; gcc
-fsanitize=address).

[full commit](https://git.savannah.nongnu.org/cgit/attr.git/patch/?id=14adc898a36948267bfe5c63b399996879e94c98)
