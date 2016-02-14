From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel: nf_conntrack: table full, dropping packet
Date: Sun, 14 Feb 2016 02:41:22 +0000
Message-ID: <12987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12987
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i configured nginx to serve the default index.html which get loaded in 0.01 sec.

then started a benchmark:

```
siege -c 1 -b http://10.0.0.23/
```

after 10067 requests, all further tcp packages get dropped.

that is the value of `net.ipv4.netfilter.ip_conntrack_max`.
after that you have to wait some minutes until you can open a new connection.

NixOS servers can easily get DOSed with this configuration.

One option would be to "remove nf_conntrack support from the Linux kernel, if for instance the system is not used for Network Address Translation"

another to higher `net.netfilter.nf_conntrack_max` and lower some timeouts like `net.ipv4.netfilter.ip_conntrack_generic_timeout`.

a good resource on this topic is http://pc-freak.net/blog/resolving-nf_conntrack-table-full-dropping-packet-flood-message-in-dmesg-linux-kernel-log/

tl:dr if a lot of connections are opened, the server drops new packages

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12987
