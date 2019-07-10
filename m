From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undervolt: service contains "unrecognized arguments"
Date: Wed, 10 Jul 2019 15:00:02 +0000
Message-ID: <64475.c510098617@nixpkgs.nixlore.dev>
In-Reply-To: <64475@nixpkgs.nixlore.dev>
References: <64475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64475#issuecomment-510098617
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is https://github.com/NixOS/nixpkgs/issues/63533.

This was fixed upstream in systemd https://github.com/systemd/systemd/pull/12890 and we've
backported those fixes to our fork in https://github.com/NixOS/systemd/commit/bcbaa8da9c6350cec98d888b0af8b0f6ec1ef2e1 https://github.com/NixOS/systemd/commit/aa4c4d39d75ce52664cb28d569b1ceafda7b4c06.

Pretty sure we updated systemd in nixpkgs to include that (#63784).
