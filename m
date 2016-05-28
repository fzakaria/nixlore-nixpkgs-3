From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Sat, 28 May 2016 14:09:19 +0000
Message-ID: <15562.c222310470@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-222310470
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch If it should be enabled by default, I'd rather go for `default = true` in `mkOption`. Enabling it based on `nginx.enable` and `httpd.enable` adds more complexity than it's worth. Having it set in `mkOption` is more obvious for people that look at the option documentation that way. Otherwise it says `default = false`, but is actually enabled in most cases.

I do agree that having this enabled by default would help out most people. There seem to be little to no negative consequences to creating the self-signed certificates first.

Let me know if anyone is against enabling this by default.
