From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Start new systemd services explicitly?
Date: Sun, 26 Feb 2017 16:51:38 +0000
Message-ID: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, new services added by a new NixOS configuration only get started implicitly by `switch-to-configuration` when targets wanting or requiring them get started. For example, in #23121, `httpd.service` is `wantedBy` `multi-user.target`, so it  only gets started when we call `systemctl start multi-user.target`

The issue arises when we want to add new services during startup, as we do with the EC2 userdata reconfiguration machinery. We currently only do this for EC2, but in #22105 I suggest we should generalize it, as more and more hosting/cloud providers (GCE, Packet.net, DigitalOcean, etc.) have similar functionality. It's a nice piece of functionality, since it lets you configure machines declaratively without needing to speak to them directly (e.g., in EC2 autoscaling groups, secure setups where the machine configuring boxes doesn't necessarily have access to the network the boxes go into, etc.).

When adding units at startup, the target that wants a given service might not be active yet. In #23121, we don't start `multi-user.target` because it hasn't been activated yet, and we probably shouldn't start it that early in the boot process.

I'm not sure how best to solve this. We could make `switch-to-configuration.pl` explicitly enumerate new services added in a new configuration and call `systemctl start --no-block` on it (as suggested in [this blog post](http://dustymabe.com/2015/08/03/installingstarting-systemd-services-using-cloud-init/)), or we could possibly get the pre-existing targets (which are still starting up) to somehow trigger new services that want them. I don't know how to tell `systemd` to do that though...

Or maybe it makes sense to call `systemctl start --noblock default.target` on every invocation of `switch-to-configuration.pl`?

cc @edolstra @wkennington @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23221
