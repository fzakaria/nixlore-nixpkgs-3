From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kdeconnect: add sshfs dependency and provide NixOS module
Date: Tue, 01 Aug 2017 07:15:27 +0000
Message-ID: <27806.c319288512@nixpkgs.nixlore.dev>
In-Reply-To: <27806@nixpkgs.nixlore.dev>
References: <27806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27806#issuecomment-319288512
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah it would be more like a user service.

Indeed, and NixOS services are mostly system services. This might be something for https://github.com/NixOS/nixpkgs/pull/9250.

> that Nixos has a firewall and the ports for kdeconnect needs to be opened.

Having a service open ports on a firewall is also frowned upon, at least with its current implementation. Please read https://github.com/NixOS/nixpkgs/issues/19504. The idea of a firewall is to block everything by default unless configured otherwise.

> This should at least be documented (required open ports and how).

The firewall is documented in the NixOS manual, https://nixos.org/nixos/manual/index.html#sec-firewall. If you need access to ports you should know that, which means knowing your application, and therefore it is the task of upstream to document that properly. Sure, it may definitely be helpful if we could communicate/suggest somehow that ports need to be opened. Maybe its an idea to use `drv.meta` for that?
