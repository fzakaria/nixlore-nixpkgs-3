From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Fri, 07 Jan 2022 11:59:22 +0000
Message-ID: <34084.c1007352341@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1007352341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you diagnosed my error such that it may be related to `systemd`? If you searched, what was the keyword? Or is it from your abundunt experience related to the nix packing errors?

I got it from “Unit file chrome-remote-desktop@sepiabrown.service does not exist”.

Unit file is systemd terminology for services and other similar objects. The `@` in the name means it is a template instance. The reason services typically do not exist are because systemd is not aware of a package and `systemd.packages` option is a method to link package’s units into systemd directory tree.

> The error message changed to
> 
> `[0107/111426.778860:ERROR:daemon_controller_delegate_linux.cc(98)] Failed to enable unit: File /etc/systemd/system/multi-user.target.wants/chrome-remote-desktop@sepiabrown.service: Read-only file system [0107/111426.778976:ERROR:daemon_controller_delegate_linux.cc(204)] Failed to start host. `

I guess that means the program is trying to run `systemctl enable chrome-remote-desktop@sepiabrown.service` or something like that, which will obviously fail. You can see the full imperative process in https://ibug.io/blog/2019/07/systemd-service-template/ but I am not completely sure how to translate it to declarative config. Maybe something like https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-821226075.

I assume the program or systemd will not try to enable (and thus try to create the symlink) for already enabled service. But if it does, we would need to patch the program.
