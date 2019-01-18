From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: virtualbox docs update
Date: Fri, 18 Jan 2019 03:56:35 +0000
Message-ID: <54247.rc248921239@nixpkgs.nixlore.dev>
In-Reply-To: <54247.patch.cc4c5a1304bd@nixpkgs.nixlore.dev>
References: <54247@nixpkgs.nixlore.dev> <54247.patch.cc4c5a1304bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54247#discussion_r248921239
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.xml b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
> @@ -77,7 +77,10 @@
>    Shared folders can be given a name and a path in the host system in the
>    VirtualBox settings (Machine / Settings / Shared Folders, then click on the
>    "Add" icon). Add the following to the
> -  <literal>/etc/nixos/configuration.nix</literal> to auto-mount them:
> +  <literal>/etc/nixos/configuration.nix</literal> to auto-mount them. If you
> +   do not add <literal>"nofail"</literal>, the system will no boot properly.
> +   The same goes for disabling <literal>rngd</literal> which is normally used

Same here, in the following snippet, it would be best to also provide the configuration.
