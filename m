From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't support getting hostname from DHCP server
Date: Sat, 20 Jun 2020 13:38:59 +0000
Message-ID: <74847.c646995851@nixpkgs.nixlore.dev>
In-Reply-To: <74847@nixpkgs.nixlore.dev>
References: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847#issuecomment-646995851
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I thought about it, but unfortunately I cannot easily test this currently due to some ongoing setup changes. Would be best if someone who uses NetworkManager could give it a shot (is anyone in this thread interested and has time?). If it would help I could create a PR, but testing is the actual work.

As for the implementation: I think it would be best to drop [that part of our systemd patch](https://github.com/NixOS/nixpkgs/blob/eb73b71df40b7bac8c2e961b217303e6e17c4355/pkgs/os-specific/linux/systemd/0007-hostnamed-localed-timedated-disable-methods-that-cha.patch#L21) entirely. I.e. always allow `method_set_hostname` (unconditionally) and only deny `method_set_static_hostname`. Then depending on if `networking.hostName` is empty or not it should only allow to set the transient hostname (vs. additionally the static hostname).

From `man hostnamectl`:
> This tool distinguishes three different hostnames: the high-level "pretty"
> hostname which might include all kinds of special characters (e.g. "Lennart's
> Laptop"), the static hostname which is used to initialize the kernel hostname at
> boot (e.g. "lennarts-laptop"), and the transient hostname which is a fallback
> value received from network configuration. If a static hostname is set, and is
> valid (something other than localhost), then the transient hostname is not used.
