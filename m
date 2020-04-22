From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Wed, 22 Apr 2020 13:25:11 +0000
Message-ID: <85707.c617777444@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-617777444
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobrs If you're up to it, you could git bisect on libinput. It could be rather time consuming, but it looks like a regression.

I good way would be to clone libinput, and overrideAttrs the libinput attribute in the module to change `src =` to it.
