From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-keyring: add gcr dependency to service
Date: Wed, 11 May 2016 12:58:53 +0000
Message-ID: <15365.c218451375@nixpkgs.nixlore.dev>
In-Reply-To: <15365@nixpkgs.nixlore.dev>
References: <15365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15365#issuecomment-218451375
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus doesn't look like it. Seahorse in those traces seems to miss `org.a11y.Bus`, that would be provided by `at-spi2-core` https://github.com/GNOME/at-spi2-core/blob/master/bus/org.a11y.Bus.service.in

Try `services.gnome3.at-spi2-core.enable = true`
