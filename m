From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Tue, 09 Apr 2019 20:28:11 +0000
Message-ID: <59211.r224623657@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#pullrequestreview-224623657
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the contribution!

There are two thoughts of mine:

* Isn't the `registration.yaml` required for the service? I currently generate those locally (that should be documented then) and add it to `mautrix-whatsapp` using `-r ${./registration.yaml}`. Also, `matrix-synapse` seems to require the app-service configuration file. In NixOS it can be added with `services.matrix-synapse.app_service_config_files`.

* In the long-term I'd like to see some kind of `services.matrix-bridges` module where one can configure several bridges for different chat protocols.  I guess that right now it should be possible to create some kind of "abstract" module that can be used for `mautrix-whatsapp` and `mautrix-telegram`, but not sure if that's out of scope here.
