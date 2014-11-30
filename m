From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Sun, 30 Nov 2014 17:36:56 +0000
Message-ID: <5162.c64992695@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-64992695
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about the label.

And no, I did understand what the patch did. Indeed it's still managed through nixos, so it's not really dirty or impure, I just didn't see the added value, or any new functionality opening up.  Since it would still require every package that needs a resume-hook to get a nixos module (because there is no way for a package itself to plug into some /etc), there were no gains, because with current nixos systemd functionality stuff would already work, through a superior interface. 

I agree about the manuals. Of course we should aim for quality. But I found your proposal to delete a page just because it contains some inapplicable interface references a bit over-the-top :)
Feel free to patch man pages if you think they will confuse users. You can do it just for this one, or do a quick grep for /etc or /usr or /lib/systemd and patch some more. Probably open some other issue(s) for documentation though, so this one is just for the hibernate/sleep functionality.

The interface indeed seems to change a bit, nice catch!
I don't think this will matter indeed, but if we ever encounter such a case where it will, we can split up (pre/post)sleep and post-resume into post-hibernate post-suspend post-hybrid-sleep and so on. For now I think this will complicate things needlessly.
