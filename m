From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: user, forwarding and local state dir
Date: Mon, 05 Aug 2019 03:06:55 +0000
Message-ID: <65878.c518069506@nixpkgs.nixlore.dev>
In-Reply-To: <65878@nixpkgs.nixlore.dev>
References: <65878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65878#issuecomment-518069506
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   that sounds similar to the openFirewall option: you very likely need it
>   but we cna't enable it by default.

I disagree. For random service foo, with openFirewall you *have* to either use that option *or* open the firewall yourself.

Without this option, things still work - you are probably likely to want to enable it but you don't have to and you don't have to do anything else.

>   Aren't there some UDP ports that should
>   be open as well ? would it make sense to make ports configurable (I
>   believe that's common to avoid scans on specific ports) ?

OpenVPN can run over TCP and UDP, but yes, we do need to open ports.

Currently, we expose very few of the options and basically have the user throw in a bunch of text that will end up in the configuration file. Whether that's by design or because the initial author just wanted to get up and running quickly I cannot say.

Now, port and protocol would make sense to promote to config options as it would allow us to open the firewalls through a toggle as you mention but I don't think that's part of the scope here. We definitely should do it (and add a test!) though.
