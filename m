From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Wed, 10 Jan 2018 20:03:51 +0000
Message-ID: <32555.c356720168@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-356720168
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that only messages from systemd are hidden if `quiet` and `loglevel=4` are present in the kernel parameters with `quiet` mentioned before `loglevel=4` as mentioned [here](https://wiki.archlinux.org/index.php/Silent_boot#Kernel_parameters). However, I'm not sure whether the NixOS configuration option `boot.consoleLogLevel` ensures that `quiet` is present before `loglevel=4` is appended.
Moreover, as @michaelpj mentioned, I'm also not sure how I can hide the non-critical `NixOS Stage 1` and `NixOS Stage 2` messages.
