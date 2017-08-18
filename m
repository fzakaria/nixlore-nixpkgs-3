From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/usbguard: create package and module
Date: Fri, 18 Aug 2017 12:05:35 +0000
Message-ID: <28363.rc133942931@nixpkgs.nixlore.dev>
In-Reply-To: <28363.rc133888912@nixpkgs.nixlore.dev>
References: <28363@nixpkgs.nixlore.dev> <28363.rc133888912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28363#discussion_r133942931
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

It does attempt to write the file, when the user tries to do save daemon settings from the applet. In order to be able to maintain the config inside the nixstore I did not see a better way. (if this tries to open rw the daemon just exists)
