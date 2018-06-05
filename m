From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Tue, 05 Jun 2018 00:10:49 +0000
Message-ID: <40356.rc192914948@nixpkgs.nixlore.dev>
In-Reply-To: <40356.patch.fd95f532e0a0@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev> <40356.patch.fd95f532e0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#discussion_r192914948
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/patches/0001-Disable-fragile-tests-libstd-net-tcp-on-Darwin-Linux.patch b/pkgs/development/compilers/rust/patches/0001-Disable-fragile-tests-libstd-net-tcp-on-Darwin-Linux.patch
> @@ -1,53 +0,0 @@
> [...]
> -     #[test]
> -     fn ttl() {
> -         let ttl = 100;
> -@@ -1568,6 +1573,7 @@ mod tests {
> -         })
> -     }
> -
> -+    #[cfg_attr(target_os = "linux", ignore)]

we still need this one on Linux
