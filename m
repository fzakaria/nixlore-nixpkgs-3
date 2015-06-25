From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL_CERT_FILE should be in systemd.globalEnvironment (See #8247 instead)
Date: Thu, 25 Jun 2015 17:24:16 +0000
Message-ID: <8486.c115332802@nixpkgs.nixlore.dev>
In-Reply-To: <8486@nixpkgs.nixlore.dev>
References: <8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8486#issuecomment-115332802
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. In general, the global systemd environment should be kept small, just like the default $PATH should be kept small, for these reasons:
- Any change to a global dependency will cause _all_ services to be restarted by `switch-to-configuration`. And most services don't actually use SSL_CERT_FILE.
- For reproducibility, implicit dependencies should be minimized, so global dependencies should be used sparingly.
