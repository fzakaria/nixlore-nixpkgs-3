From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 29 May 2020 10:44:13 +0000
Message-ID: <76542.c635905383@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-635905383
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [`bash` ML thread](https://lists.gnu.org/archive/html/bug-bash/2014-06/msg00020.html) got no response on the patch contents (probably because each email contained a binary build, and each mail was 6MiB big)

Maybe someone wants to follow up there on this, but I consider bash and zsh not using the fqdn, but only what's written in `/etc/hostname` for `\H`or `%M` the annoyance / bug here, not NixOS not accepting FQDNs in `/etc/hostname` anymore.

https://github.com/systemd/systemd/issues/15894#issuecomment-633129087 mentions `kernel.hostname` can only be 64chars, so we shouldn't try to store the fqdn here.
