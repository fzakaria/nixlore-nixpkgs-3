From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way of creating a hook for network devices?
Date: Mon, 23 Jan 2017 19:34:06 +0000
Message-ID: <21920.c274592888@nixpkgs.nixlore.dev>
In-Reply-To: <21920@nixpkgs.nixlore.dev>
References: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920#issuecomment-274592888
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I was unaware of this, but does it really work? I am not able to get it to work.

When I add something like this to my configuration.nix:
`networking.networkmanager.dispatcherScripts = [ { source = "path to script 1"; } { source = "path to script 2"; } ];`

**ll /etc/NetworkManager/dispatcher.d/** gives:
lrwxr-xr-x 1 root root 53 Jan 21 00:20 01nixos-ip-up -> /etc/static/NetworkManager/dispatcher.d/01nixos-ip-up
lrwxr-xr-x 1 root root 53 Jan 21 00:20 02overridedns -> /etc/static/NetworkManager/dispatcher.d/02overridedns
lrwxr-xr-x 1 root root 56 Jan 21 00:20 03userscript0001 -> /etc/static/NetworkManager/dispatcher.d/03userscript0001
lrwxr-xr-x 1 root root 56 Jan 21 00:20 03userscript0002 -> /etc/static/NetworkManager/dispatcher.d/03userscript0002

**ll /etc/static/NetworkManager/dispatcher.d/** gives:

lrwxr-xr-x 1 root root 57 Jan  1  1970 01nixos-ip-up -> /nix/store/as1jk3pfb5ldhdfpkd0dqfv01yr15ak1-01nixos-ip-up
lrwxr-xr-x 1 root root 57 Jan  1  1970 02overridedns -> /nix/store/ma4242p8r8ffvbwjavkg1q8yk60gyhzx-02overridedns
lrwxr-xr-x 1 root root 60 Jan  1  1970 03userscript0001 -> /nix/store/jsydpkqrfbywb20w93f34yzddq9ln2p9-etc-unnamed-12.9
lrwxr-xr-x 1 root root 61 Jan  1  1970 03userscript0002 -> /nix/store/0y91ndjiiy16i9mhvwlf572zgn44fa2b-etc-unnamed-12.10

**ll /nix/store/as1jk3pfb5ldhdfpkd0dqfv01yr15ak1-01nixos-ip-up** gives:
-r-xr-xr-x 1 root root 230 Jan  1  1970 /nix/store/as1jk3pfb5ldhdfpkd0dqfv01yr15ak1-01nixos-ip-up

However, **ll /nix/store/jsydpkqrfbywb20w93f34yzddq9ln2p9-etc-unnamed-12.9** gives:
-r--r--r-- 1 root root 62 Jan  1  1970 /nix/store/jsydpkqrfbywb20w93f34yzddq9ln2p9-etc-unnamed-12.9

The latter does not have the executable flag set. Am I doing or thinking wrong or is it actually wrong?
