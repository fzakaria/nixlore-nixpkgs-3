From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazaar doesn't work (cannot find SSL CA certificates)
Date: Fri, 15 Nov 2013 02:29:48 +0000
Message-ID: <1216.c28542834@nixpkgs.nixlore.dev>
In-Reply-To: <1216@nixpkgs.nixlore.dev>
References: <1216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1216#issuecomment-28542834
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you can do:

$ mkdir ~/.bazaar && echo -e "[DEFAULT]\nssl.ca_certs = /etc/ssl/certs/ca-bundle.crt\n" > ~/.bazaar/bazaar.conf
