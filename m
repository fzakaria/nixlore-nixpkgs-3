From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Use systemd-tmpfiles to manage /etc symlinks
Date: Sun, 30 Sep 2018 19:26:00 +0000
Message-ID: <47453.c425744933@nixpkgs.nixlore.dev>
In-Reply-To: <47453@nixpkgs.nixlore.dev>
References: <47453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47453#issuecomment-425744933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By reading your description it seems to be similar to how the current `/etc/static` is build except that it does not need a special filesystem. Therefore I do not think squashfs would provide us a benefit. Since you are build read-only systems, you might be also interested in the configuration of the [aarch64 builder](https://github.com/nix-community/aarch64-build-box) written by @grahamc, that uses overlayfs instead. Also I am not sure if everything was non-persistent.
