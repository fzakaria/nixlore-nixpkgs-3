From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Wed, 21 Jun 2017 00:33:43 +0000
Message-ID: <24986.c309929270@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-309929270
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got rid of last few warnings. Added at_spi2_core as optional, enabling atspiSupport gets rid of warning:

```
17:16:03.997 WARNING Onboard.Keyboard: Atspi typelib missing, at-spi key-synth unavailable
17:16:04.009 WARNING Onboard.AtspiStateTracker: Atspi typelib missing, auto-show unavailable
```

Enable service 'services.gnome3.at-spi2-core.enable = true' to get rid of warning:

```
WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
```
