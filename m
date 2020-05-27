From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/public-inbox: init
Date: Wed, 27 May 2020 00:36:52 +0000
Message-ID: <77450.c634354099@nixpkgs.nixlore.dev>
In-Reply-To: <77450@nixpkgs.nixlore.dev>
References: <77450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77450#issuecomment-634354099
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work @alyssais, thanks!

One remaining fix though, setting ˋmda.spamCheck == nullˋ does not work as expected because ˋpublicinboxmda.spamcheckˋ will be discarded by ˋconfigToListˋ. Note that in order to properly disable spamcheck in the final config, one has to set ˋpublicinboxmda.spamcheckˋ to something (eg. "none") to make public-inbox-mda work; it does not work to simply set the option to an empty string: public-inbox-mda still searches and fails to find ˋspamcˋ. (**edit**: it actually must be set to "none" in this case according to https://public-inbox.org/public-inbox-config.html )

~Also, it would be great to expose ˋenvironmentˋ as a config option for people like me who want to use rspamd instead of spamassassin and may therefore prefer to pipe rspamc into public-inbox-mda from a script in a ˋservices.postfix.masterConfig.rspamdˋ. Instead of passing by the ˋ.forwardˋ.~ **edit**: well, all this would be needed only when rspamd is not used as a postfix milter, eg. to apply rspamd's check "per user" (milter is not yet dispatched to users), but this is a very advanced config and NixOS' default to using ˋsmtpd_milters = unix:/run/rspamd.sockˋ.

And it would be even greater to expose config options using the ˋsettingsˋ scheme of https://github.com/NixOS/rfcs/pull/42 (as done for example in the ˋsanoidˋ module). What do you think?
