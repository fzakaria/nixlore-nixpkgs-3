From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Sun, 01 Jan 2017 22:02:49 +0000
Message-ID: <21566.c269921601@nixpkgs.nixlore.dev>
In-Reply-To: <21566@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#issuecomment-269921601
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: I think it's because they are fetching more than just the "transient" hostname that you get from the kernel. Basically, they get "PrettyHostname", "StaticHostname" and "Chassis", all provided by org.freedesktop.hostname1[1].

See bluez code here: http://git.kernel.org/cgit/bluetooth/bluez.git/tree/plugins/hostname.c#n133

[1] https://www.freedesktop.org/wiki/Software/systemd/hostnamed/

---

I thought about patching bluez at first. But when I saw that hostnamectl prints "Static hostname: n/a" without an ```/etc/hostname``` file, I dropped that thought. (How much energy should we spend to work around/against upstream?)

Another option could be patching systemd to treat the hostname from the kernel as "static hostname". But I kind of like the idea of a static vs transient hostname. Snippet from hostnamed documentation:

> The transient (dynamic) host name is the one configured via the kernel's sethostbyname(). It can be different from the static hostname in case DHCP or mDNS have been configured to change the name based on network information.
