From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically open ports for matrix synapse server
Date: Tue, 31 Jan 2017 23:35:53 +0000
Message-ID: <22328.c276528738@nixpkgs.nixlore.dev>
In-Reply-To: <22328@nixpkgs.nixlore.dev>
References: <22328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22328#issuecomment-276528738
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be said about most of our services. It'd be nice if we could abstract over common service patterns like the enable option and port settings. I.e., some sort of function that produces the `{ config, ... }: { options = ...; config = ... }` structure but takes care of automatically managing common repetitive crap like this.

Ideal to me feels like:

1. Global setting, `firewall.openServicePortsByDefault`, defaulting to `false`
2. Every service (via some abstraction over services) has a `service.foo.openPorts`, with a default value of `firewall.openServicePortsByDefault`
3. Now if you set `firewall.openServicePortsByDefault = true;`, services open ports by default, but you can opt individual services out by setting `service.foo.openPorts = false;`

Either way see #19504
