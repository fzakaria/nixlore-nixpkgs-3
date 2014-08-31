From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: interfaceMonitor usability
Date: Sun, 31 Aug 2014 10:28:42 +0000
Message-ID: <3891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3891
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So networking.interfaceMonitor.enable breaks nixops activations since ifplugd fails, try enabling it and running nixos-rebuild.

I think the option networking.interfaceMonitor is confusing. It isn't clear that its primary usage is for running a shell script. We have useDHCP which works the same way, since dhcpcd reinitializes itself on iface changes. I don't know about static configurations, i.e. if ifplugd helps here(someone else might chime in).

I think it should be marked for removal or deprecation. Otherwise the ifplugd service needs to be updated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3891
