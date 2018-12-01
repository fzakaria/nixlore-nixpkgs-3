From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway-beta module: prevents cli args from getting to sway
Date: Sat, 01 Dec 2018 14:26:58 +0000
Message-ID: <51303.c443429995@nixpkgs.nixlore.dev>
In-Reply-To: <51303@nixpkgs.nixlore.dev>
References: <51303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51303#issuecomment-443429995
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation is a bit complicated because it actually depends on the arguments whether we should start a D-Bus session or not. E.g. a user might want to use "--config", "--debug", "--verbose", "--unsupported-gpu", "--my-next-gpu-wont-be-nvidia", their respective short options, or a combination of them. This makes it IMO a bit too complicated/unnecessary to decide whether we should start a D-Bus session or not. As a result it might be actually better to always start a D-Bus session, even though it is unnecessary for "version", etc. I've tried to improve the current situation in #51316, but it still isn't perfect. It avoids starting a new D-Bus session if `$DBUS_SESSION_BUS_ADDRESS` is already set and doesn't re-run `extraSessionCommands` if possible (this e.g. helps when "sway --version", "--get-socketpath", etc. is used form withing a Sway session, which is probably the most common use case).
