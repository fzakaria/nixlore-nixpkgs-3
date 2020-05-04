From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 04 May 2020 19:01:15 +0000
Message-ID: <82920.c623645643@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-623645643
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* Rebased on top of @NinjaTrappeur's #86067 which should make Jitsi Meet work a bit better with Prosody instance shared for other use.
* Split off JiCoFo to a separate module. Even though 99 % of users will want to run it on the same host as Prosody, this has two advantages:
  * Less complexity in `jitsi-meet.nix` and coupling of the two modules through a defined set of options.
  * `jitsi-meet.nix` now acts purely as an "integration" module that configures other "service" modules. Should make it easier to integrate them in a different way if one desires.
* Secrets for the "service" modules are now configured using the `passwordFile` pattern, i.e. you provide a path to file containing the secret. The "integration" module generates these files for you, unless you want to explicitly set videobridge password for connecting multiple videobridges to one Prosody instance. This change does not require any action if you're upgrading from previous version of this PR.
* Self-signed prosody certificate is now generated using `openssl` instead of `prosodyctl cert generate` and it is now not needed to regenerate the cert. ACME integration is still on TODO list.
* `services.jitsi-meet.extraConfig` option was added to allow injecting javascript for bridge selection logic (cc @ArdaXi)

According to https://github.com/jitsi/jitsi-meet/blob/master/doc/scalable-installation.md#jitsi-videobridge2 it should be no longer needed to configure IP addresses when running behind NAT - can someone confirm this please?
