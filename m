From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot/initrd regression in remote (ssh) cryptsetup of root partition in 18.09 vs 18.03
Date: Fri, 02 Nov 2018 00:34:01 +0000
Message-ID: <49578.c435232676@nixpkgs.nixlore.dev>
In-Reply-To: <49578@nixpkgs.nixlore.dev>
References: <49578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49578#issuecomment-435232676
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I don't know what the proper way to do it is, but the easiest way to do this run [`cryptsetup-askpass`][cryptsetup-askpass] directly, and it will send the keys to the boot process over the ramfs. You can also use the internal interface of `cryptsetup-askpass` directly:

```
echo 'passphrase' > /crypt-ramfs/passphrase
```



[cryptsetup-askpass]: https://github.com/NixOS/nixpkgs/blob/76977590faed8e57c8e7d43769e20a4cde3daa14/nixos/modules/system/boot/luksroot.nix#L307
