From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spam Assassin Server: IPv6 related error in Perl when invoking sa-update
Date: Fri, 18 Nov 2016 07:55:19 +0000
Message-ID: <20450.c261470240@nixpkgs.nixlore.dev>
In-Reply-To: <20450@nixpkgs.nixlore.dev>
References: <20450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20450#issuecomment-261470240
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to lookup the required version of Perl and that does not seem to be the problem since it says:

"Perl 5.8.1 or a later version is required."
(Above is an excerpt from: https://github.com/apache/spamassassin/blob/3.4/INSTALL)

Instead, it seems like the latest Perl version in nixpkgs for release 16.09 is used:
https://github.com/NixOS/nixpkgs/blob/release-16.09/pkgs/development/interpreters/perl/default.nix

I found a similar problem reported here: https://rt.cpan.org/Public/Bug/Display.html?id=65599

According to the ticket above, the function (in my case it is pack_sockaddr_in6 and not pack_sockaddr_in) actually it is is called with the wrong type.
