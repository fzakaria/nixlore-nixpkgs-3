From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH in /var/lib/cups/cupsd.conf can become outdated
Date: Sat, 03 Dec 2016 08:56:46 +0000
Message-ID: <20806.c264626986@nixpkgs.nixlore.dev>
In-Reply-To: <20806@nixpkgs.nixlore.dev>
References: <20806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20806#issuecomment-264626986
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I had the same problem in OctoPrint service. It was solved by writing a small piece of software for updating YAML trees (like `recursiveUpdate` in Nix) and making `preStart` "patch" current configuration with Nix-overridden values. Works perfectly but it would be much more difficult in CUPS (`cupsd.conf` is some kind of ad-hoc mix between XML and custom plain format).
