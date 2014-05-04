From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub's root should be set inside menuentries
Date: Sun, 04 May 2014 10:03:25 +0000
Message-ID: <2494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday I successfully installed NixOS and got it to dual-boot with Debian Sid. Something struck me when I read the grub.cfg files of both of them (I used `configfile` to load one as a submenu of the other). In the Debian one, the `set root=...` command was repeated for each kernel, inside the braces of `menuentry`, whereas NixOS put it once before all the configurations.

The problem could arise because Grub's environment variables are mutable. In my case, both distribution booted just fine, but the `root` variable was set globally at NixOS's convenience. Thus, if I had two distributions who set the variable globally in their file, one of them, the one whose file would get loaded earlier, wouldn't start because the other would override `root`.

Illustration at https://gist.github.com/fistonbettens/8adbddbf051d3b3a7e19

IMO, NixOS's GRUB module should be changed to behave nicely to other distros. Perhaps I'll try and present a patch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2494
