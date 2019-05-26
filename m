From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tengine: 2.2.3 -> 2.3.0
Date: Sun, 26 May 2019 21:08:06 +0000
Message-ID: <61907.rc287614465@nixpkgs.nixlore.dev>
In-Reply-To: <61907.patch.c9156695cc7b@nixpkgs.nixlore.dev>
References: <61907@nixpkgs.nixlore.dev> <61907.patch.c9156695cc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61907#discussion_r287614465
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
> @@ -54,15 +60,30 @@ stdenv.mkDerivation rec {
>      "--without-mail_pop3_module"
>      "--without-mail_imap_module"
>      "--without-mail_smtp_module"
> -  ] ++ optional withIPv6 [
> -    "--with-ipv6"
> +  ] ++ optional withSream [

```suggestion
  ] ++ optional withStream [
```
