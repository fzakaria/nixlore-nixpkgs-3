From: "o8opi" <o8opi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: Hardened kernel flags
Date: Sat, 04 Jun 2022 11:12:20 +0000
Message-ID: <76850.c1146590000@nixpkgs.nixlore.dev>
In-Reply-To: <76850@nixpkgs.nixlore.dev>
References: <76850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76850#issuecomment-1146590000
X-GitHub-Login: o8opi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Established a comparison between NixOs 5.18 (latest) kernel and  Alpine Edge, Fedora 34, and Debian Buster based on the kconfig-hardened-check tool

Here are the results:
[comparison.txt](https://github.com/NixOS/nixpkgs/files/8837531/comparison.txt)

I suggest we can start considering the commonly properly-configured security options, (at the end of the file).

Another configuration option that is not properly set and could be considered is the [CONFIG_GCC_PLUGIN_STACKLEAK](https://www.kernel.org/doc/html/v5.15-rc1/security/self-protection.html),
Also : 
DEFAULT_MMAP_MIN_ADDR set to 65536

Currently compiling the 5.18 kernel with some of these options.

As to the NixOs (5.17) hardened, this is the comparison with Archlinux's hardened kernel:
[hardenedcomp.txt](https://github.com/NixOS/nixpkgs/files/8837544/hardenedcomp.txt).


Getting NixOS's kernel configs : a13xp0p0v/kconfig-hardened-check#64
