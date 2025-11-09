From: "dniku" <dniku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd
Date: Sun, 09 Nov 2025 10:46:07 +0000
Message-ID: <63941.c3507949718@nixpkgs.nixlore.dev>
In-Reply-To: <63941@nixpkgs.nixlore.dev>
References: <63941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63941#issuecomment-3507949718
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible for me. A workaround is to enable `resolved`:
```
services.resolved.enable = true;
networking.networkmanager.dns = "systemd-resolved";
```
