From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Wed, 06 Jun 2018 09:21:07 +0000
Message-ID: <40356.rc193346859@nixpkgs.nixlore.dev>
In-Reply-To: <40356.patch.c5d1f8f31343@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev> <40356.patch.c5d1f8f31343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#discussion_r193346859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/patches/net-tcp-disable-tests.patch b/pkgs/development/compilers/rust/patches/net-tcp-disable-tests.patch
> @@ -0,0 +1,104 @@
> [...]
> +     #[test]
> +     fn peek() {
> +         each_ip(&mut |addr| {
> +@@ -1679,6 +1689,7 @@ mod tests {
> +     }
> + 
> +     #[test]
> ++    #[cfg_attr(target_os = "linux", target_os = "macos", ignore)]

This should be:

```
#[cfg_attr(any(target_os = "linux", target_os = "macos"), ignore)]
```
