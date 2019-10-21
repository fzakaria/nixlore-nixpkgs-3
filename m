From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox 70
Date: Mon, 21 Oct 2019 22:13:12 +0000
Message-ID: <71580.c544730237@nixpkgs.nixlore.dev>
In-Reply-To: <71580@nixpkgs.nixlore.dev>
References: <71580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71580#issuecomment-544730237
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the other solutions documented [here](https://support.mozilla.org/en-US/kb/configuring-networks-disable-dns-over-https) (probing for a canary domain, `security.enterprise_roots.enabled`) don't really apply, so enterprice policies might be the way to configure this.

According to their docs, this could be accomplished by adding a `policies.json` file into a `distribution` folder below the "installation directory". I didn't `strace` yet where our firefox looks for it.

The appropriate policy would be `DNSOverHTTPS`, and an example json is documented here: https://github.com/mozilla/policy-templates/blob/master/README.md#dnsoverhttps

This also allows pointing to another DoH server, if sb. wanted to do that.

If we do this, we probably want to point firefox to look for that in the wrapper, so policies can be redefined without having to recompile `firefox-unwrapped`
