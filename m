From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Sat, 11 Apr 2020 08:44:06 +0000
Message-ID: <84955.c612368762@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-612368762
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just apply the systemd semantics here, which basically translates to this?

> if it's a single value, it can be overridden by defining it again, if it's a list type and there's an assignment to the empty string, the entire list prior to this is reset?

We can't really "make fields disappear" if we ship a upstream unit and just add overrides on top.
