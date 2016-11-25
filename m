From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spam Assassin Server: IPv6 related error in Perl when invoking sa-update
Date: Fri, 25 Nov 2016 00:30:03 +0000
Message-ID: <20450.c262859486@nixpkgs.nixlore.dev>
In-Reply-To: <20450@nixpkgs.nixlore.dev>
References: <20450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20450#issuecomment-262859486
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having seen that one can run sa-update with only IPv4 support, I got an idea, since I got a 'Bad arg length Socket::pack_sockaddr_in6', I invoked `sa-update -4`. This made sa-update to complain about:

config: no configuration text or files found! do you need to run 'sa-update'?
Timeout::_run: check: no loaded plugin implements 'check_main': cannot scan!
Check that the necessary '.pre' files are in the config directory.
At a minimum, v320.pre loads the Check plugin which is required.

This looked much more promising. In spamassassin.nix, I found `CONFDIR=/etc/spamassassin`. I verified that this directory did not contain any configuration and copied v320.pre from $(dirname $(readlink /run/current-system/sw/bin/spamd))/../share/spamassassin/

Now sa-update -4 seems to update successfully.

To me it seems to be a bug when running sa-update with IPv6 support.

I have not debugged the Perl more so I really do not know why `Socket::pack_sockaddr_in6` is 0 length.

I do not have much knowledge about IPv6 but it seems I have been assigned an IPv6 address on my active network interface, so the problem is probably not that an IPv6 address is missing. Although an IPv6 address would be missing, I do not think one should get such a Perl error.
