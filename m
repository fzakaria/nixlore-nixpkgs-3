From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix systemd resolved nsswitch loading and clearly state NSS module's dependency on nscd
Date: Thu, 29 Jun 2017 17:13:04 +0000
Message-ID: <26967.c312032349@nixpkgs.nixlore.dev>
In-Reply-To: <26967@nixpkgs.nixlore.dev>
References: <26967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26967#issuecomment-312032349
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what we can do would be:

* Add assertion to nssModules to depend on nscd
* Add systemd modules to nssModules only if nscd is enabled
* Add another assertion in nsswitch for all dynamic modules, like “assert = resolved.enable || … || ldap.enable => nscd.enable”

Does that seem sensible? It operates on the assumption that any of these services are not really useful without nsswitch.conf, but I guess that's the case.

I think I'll try to write the code for that.
