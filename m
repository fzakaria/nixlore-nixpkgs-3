From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Tue, 31 Mar 2020 09:04:07 +0000
Message-ID: <18012.c606495647@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-606495647
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this is due to the authentication agent not running. I am on Ubuntu, but maybe this will help in solving this problem:

I had to install policykit-1-gnome:

    sudo apt install policykit-1-gnome

And then run it (same terminal using &, other terminal, or adding it to autostart all worked):

    /usr/lib/policykit-1-gnome/polkit-gnome-authentication-agent-1

After that pkexec worked as expected.
