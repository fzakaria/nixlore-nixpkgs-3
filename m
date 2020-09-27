From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: Add NSS modules path to dbus system bus service
Date: Sun, 27 Sep 2020 16:48:41 +0000
Message-ID: <41635.c699659006@nixpkgs.nixlore.dev>
In-Reply-To: <41635@nixpkgs.nixlore.dev>
References: <41635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41635#issuecomment-699659006
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dbus is unaware of `nscd`'s existence. All the logic for delegating `getent` syscalls to `nscd` is in `glibc` itself. If the `nscd` socket is present, then `glibc` will redirect `getent` syscalls to `nscd` instead of `dlopen`'ing nss modules by itself. This is how we make sure that all processes in NixOS have a consistent view of what NSS modules are there without any ABI issues.

That is how I understood the architecture, as well. Then reality happened and it did no longer match.

> Do you maybe still remember what your LDAP setup looked like? Were you using `sssd` by any chance?

I used (and still do) sssd.

The configuration is along the lines:
```
        [sssd]
        services = nss, pam

        [domain/mydomain]
        id_provider = ldap
        auth_provider = krb5
        access_provider = ldap
        chpass_provider = none
```

> 
> Also do you remember what part of dbus was misbehaving? was it a dbus service? Or specifically dbus itself?

My commit message (in our corporate environment) reads: dbus system daemon resolves UIDs by hand without asking nscd.

So, maybe the socket is not (reliably) present or not accessible to it. If I remember correctly (big if), the effect was that normal users could no longer use network manager and the likes due to access restrictions (based on errors in dbus).
