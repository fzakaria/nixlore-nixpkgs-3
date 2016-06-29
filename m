From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audit still outputs messages after being disabled
Date: Wed, 29 Jun 2016 12:20:50 +0000
Message-ID: <16590.c229339558@nixpkgs.nixlore.dev>
In-Reply-To: <16590@nixpkgs.nixlore.dev>
References: <16590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16590#issuecomment-229339558
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is probably journald enabling it: https://github.com/systemd/systemd/issues/959. I suppose we should add an `audit=0` kernel boot parameter if `security.audit.enable = false` is set.

BTW, it'd probably be useful to consider disabling audit by default, as I'm not sure if it does anything useful by default, except printing those stupid message.  Also especially so if the performance impact as described in https://fedorahosted.org/fesco/ticket/1311 occurs in our default configuration...
