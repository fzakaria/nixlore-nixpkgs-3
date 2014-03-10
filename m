From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/couchdb: fix stopping of service, by making it non-forking, a few other improvments
Date: Mon, 10 Mar 2014 16:08:02 +0000
Message-ID: <1911.c37199851@nixpkgs.nixlore.dev>
In-Reply-To: <1911@nixpkgs.nixlore.dev>
References: <1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37199851
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forking does usually indicate "ready", but if an application wants to be more specific it can communicate this fact through dbus or systemd_notify.

An even nicer option is for systemd to create the listening socket and hand it over to couchdb once it's ready. Any early connections will be held/buffered until the application itself takes over.
Of course the daemon itself needs to support this, but it's usually not too hard to add.
