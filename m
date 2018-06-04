From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Mon, 04 Jun 2018 16:59:28 +0000
Message-ID: <39225.c394426244@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-394426244
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looked promising, but after looking into it more I don't think randstruct is the problem. For one, randstruct was added in 4.13, and we didn't have any problems until 4.16. Also, I don't think it is enabled by default and NixOS does not enable it AFAIK. It is controlled by the option `CONFIG_GCC_PLUGIN_RANDSTRUCT`, which does not appear in the diff between the Arch and NixOS kernel I posted earlier.

Lastly, the module loader will refuse to load modules with the wrong seed. This is demonstrated in #30316, where the `linux-hardened` package used to enable `GCC_PLUGIN_RANDSTRUCT`, which prevented the VirtualBox modules from loading.
