From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Tue, 08 Oct 2019 17:42:43 +0000
Message-ID: <70548.c539624599@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-539624599
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that just means that it didn't restored from hibernated image but ordinary booted instead. In that case file system was not clean of course, that's expected. It is a strong sign that something went wrong during initial boot just after hibernation. There might be something wrong with the kernel or with NixOS scripts, e.g. swap partition was not found for some reason. In my case on Fedora there were no early initramfs LVM support (my swap is on LVM volume).
