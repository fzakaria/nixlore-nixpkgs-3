From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apacheHttpd package options cannot be properly overridden
Date: Mon, 23 Nov 2015 15:12:03 +0000
Message-ID: <11226.c158963985@nixpkgs.nixlore.dev>
In-Reply-To: <11226@nixpkgs.nixlore.dev>
References: <11226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11226#issuecomment-158963985
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah.

This works:

```
apacheHttpd = super.callPackage .../pkgs/servers/http/apache-httpd/2.4.nix { sslSupport = false; ldapSupport = false; }
```

This doesn't:

```
apacheHttpd = super.apacheHttpd.override { sslSupport = false; ldapSupport = false; };
```

So it's `.override` that is using the new pkgs (and the new aprutil)... is that the correct behavior?

I guess so because otherwise it would produce a new httpd with old aprutil, right?

cc @edolstra
