From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot set hostname from DHCP
Date: Wed, 16 Oct 2019 07:08:40 +0000
Message-ID: <62034.c542556141@nixpkgs.nixlore.dev>
In-Reply-To: <62034@nixpkgs.nixlore.dev>
References: <62034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62034#issuecomment-542556141
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. This will require some patches on our systemd fork. (We currently patched out changing hostname altogether. But perhaps we should do the hostname syscalls, but not write to disk, or something along those lines. Given we're planning to move to networkd for 20.03, we should fix this somehow.
