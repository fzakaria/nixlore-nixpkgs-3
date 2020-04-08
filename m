From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 08 Apr 2020 07:07:21 +0000
Message-ID: <82920.c610789890@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-610789890
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LutzCle Assuming you have `authentication = "internal_plain"` in `services.prosody.virtualHosts.<hostName>.extraConfig`, you _should_ be able to run `prosodyctl register <username> ${services.prosody.virtualHosts.<hostName>.domain} <password>`. Note that this config _has_ to be applied before the command can be run.

That error usually occurs when the Prosody host is _not_ set up with `authentication = "internal_plain"` yet.
