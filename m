From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make daemons run as non-root
Date: Tue, 15 Jun 2021 04:02:58 +0000
Message-ID: <41092.c861151279@nixpkgs.nixlore.dev>
In-Reply-To: <41092@nixpkgs.nixlore.dev>
References: <41092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41092#issuecomment-861151279
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


There really shouldn't be anything special about running services as non-root under NixOS specifically. We're pretty tightly tied to the systemd ecosystem so the question really should be about running lighttpd as non-root under systemd.

NixOS allows us to be a little smarter about the unit files we generate (such as conditionally granting capabilities based on configuration).

My understanding is that the RecommendWay(tm) is to have systemd take care of setting up the environment and therefore change user *before* launching the service. Ideally if the service can be run with DynamicUser = true then do that.
