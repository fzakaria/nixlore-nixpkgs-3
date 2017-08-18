From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/usbguard: create package and module
Date: Fri, 18 Aug 2017 21:54:24 +0000
Message-ID: <28363.rc134062912@nixpkgs.nixlore.dev>
In-Reply-To: <28363.rc133888912@nixpkgs.nixlore.dev>
References: <28363@nixpkgs.nixlore.dev> <28363.rc133888912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28363#discussion_r134062912
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/daemon_read_only_config.patch b/pkgs/os-specific/linux/usbguard/daemon_read_only_config.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/Library/ConfigFilePrivate.cpp
> ++++ b/src/Library/ConfigFilePrivate.cpp
> +@@ -51,7 +51,7 @@ namespace usbguard
> + 
> +   void ConfigFilePrivate::open(const std::string& path)
> +   {
> +-    _stream.open(path, std::ios::in|std::ios::out);
> ++    _stream.open(path, std::ios::in);

Neither the daemon nor the applet crash when you try to save rules. 
applet writes `edit: editing failed` to stdout
