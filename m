From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/unifi: http://localhost:8443 returns invalid response, binary string
Date: Sun, 28 Jul 2019 09:23:25 +0000
Message-ID: <65389.c515747096@nixpkgs.nixlore.dev>
In-Reply-To: <65389@nixpkgs.nixlore.dev>
References: <65389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65389#issuecomment-515747096
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually as I see the situation, this isn't a bug imo. It's just that both HTTP and HTTPS use non-standard ports and therefore make the http-https mishap more easy. When I access `http://example.com:443/` I also get miscellaneous errors on many sites.

Still I have to admit that the TLS bytes are much more annoying compared to e.g. the Nginx error message.

![https](https://user-images.githubusercontent.com/11532355/62004793-ee390300-b129-11e9-8a2c-5a6c47e8c09b.png)

I haven't reported anything to Ubiquiti yet.
