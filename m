From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Sun, 13 May 2018 09:27:38 +0000
Message-ID: <40356.rc187794308@nixpkgs.nixlore.dev>
In-Reply-To: <40356.patch.fd95f532e0a0@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev> <40356.patch.fd95f532e0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#discussion_r187794308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/patches/0001-Disable-fragile-tests-libstd-net-tcp-on-Darwin-Linux.patch b/pkgs/development/compilers/rust/patches/0001-Disable-fragile-tests-libstd-net-tcp-on-Darwin-Linux.patch
> @@ -32,22 +20,19 @@ index 8d1e7882e5..2c223fb315 100644
> [...]
>           let ttl = 100;
> -@@ -1568,6 +1573,7 @@ mod tests {
> +@@ -1678,6 +1683,7 @@
>           })
>       }
>   
> -+    #[cfg_attr(target_os = "linux", ignore)]
> ++    #[cfg_attr(target_os = "macos", ignore)]

This one should be `linux` unless something has changed.
