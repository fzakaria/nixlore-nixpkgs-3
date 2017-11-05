From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc executables are not the first output and are hard to find
Date: Sun, 05 Nov 2017 23:17:47 +0000
Message-ID: <30984.c342014257@nixpkgs.nixlore.dev>
In-Reply-To: <30984@nixpkgs.nixlore.dev>
References: <30984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30984#issuecomment-342014257
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, glibc is the single exception to that policy, due to lots of existing code using something like:
````
patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 $out/bin/foo
````

So when the multiple outputs were added to glibc, the output with the libraries was made the first one to not silently break such packages. So yes, it's an unfortunate inconsistency but it's there for a trade-off.
