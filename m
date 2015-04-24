From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configure NTP server via DHCP
Date: Fri, 24 Apr 2015 22:14:08 +0000
Message-ID: <7542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7542
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is generally possible to receive NTP servers through DHCP ([RFC 2132](http://www.networksorcery.com/enp/rfc/rfc2132.txt)). Other distros like Debian already support such a automatic NTP configuration. I think it would be great if NixOS does it well.

On Debian based systems there is a `request` option inside the `/etc/dhcp/dhclient.conf` file which configures all attributes like `ntp-servers`. A simple `dhclient eth0` restarts ntp with the new configuration (which is stored under `/var/lib/ntp/ntp.conf.dhcp`)

I've no idea how to implement this feature in NixOS because NTP's config file is hard coded in the systemd service. Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7542
