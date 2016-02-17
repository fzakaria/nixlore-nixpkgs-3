From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxManage should be suid when hardening is enabled
Date: Wed, 17 Feb 2016 17:58:13 +0000
Message-ID: <12005.c185326006@nixpkgs.nixlore.dev>
In-Reply-To: <12005@nixpkgs.nixlore.dev>
References: <12005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12005#issuecomment-185326006
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire: Well, the problem is that it's largely undocumented upstream, so the only authoritative source is the source code itself, for example to find out the binaries which properly drop privileges, you have to grep for `SUPR3HardenedMain`. A better overview on which binary is a suid entry point is the installer shell script here: https://www.virtualbox.org/browser/vbox/trunk/src/VBox/Installer/linux/install.sh#L265
