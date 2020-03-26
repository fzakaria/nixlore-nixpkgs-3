From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Thu, 26 Mar 2020 14:50:22 +0000
Message-ID: <82422.c604474592@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-604474592
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have workaround of this problem (NOT A SOLUTION). It's pretty simple, in log there is info about missing file "~/.pki/nssdb/libnssckbi.so". Copying this file to real home directory doesn't change anything (probably because it is error from inside of flatpak sandbox) so I copied this file to ~/.var/app/com.valvesoftware.Steam/.pki/nssdb/ and it's working.
I used version from steam runtime but maybe nix version also work. In my case I used command:
`cp ~/.var/app/com.valvesoftware.Steam/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/nss/libnssckbi.so ~/.var/app/com.valvesoftware.Steam/.pki/nssdb/`
It also may work for other apps.
Maybe related or usefule:
https://wiki.gentoo.org/wiki/Certificates (NSS)
https://github.com/NixOS/nixpkgs/issues/8247

EDIT: Version from Nix also work.
