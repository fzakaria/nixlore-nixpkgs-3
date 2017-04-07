From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME with multiple certificates for a single domain
Date: Fri, 07 Apr 2017 23:22:54 +0000
Message-ID: <24731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24731
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm currently running web, IMAP, SMTP, and XMPP servers for a single domain on the same host.  All of them should support SSL, and I'm using letsencrypt/ACME via the (amazingly simple) NixOS integration.

Unfortunately, AFAICT, the current ACME infrastructure in NixOS only supports a single certificate per domain; the directory location and domain are tied to the same parameter (namely, the \<name\> in the security.acme.certs record).  This would be suboptimal but reasonable, except that the services (rightfully) run as separate users, and all need to read the shared certificate.  On 16.09, I could do this (hackily) by setting the user and group on the certificate; however, in 17.03 it appears that the nginx config sets the user to nginx's, thwarting my workaround.

So I'm looking at implementing this properly, with a different certificate for each service.  It seems to me that adding an option to override the domain passed to cert_le would be a good fix; something like the following would work then:
```nix
{
  security.acme.certs = {
    "example.com" = {
      /* standard config */
      user = "nginx";
    };
    "example.com-prosody" = {
      /* standard config */
      domain = "example.com";
      user = "prosody";
    };
    services.prosody.virtualHosts."example.com".ssl.key = "/var/lib/acme/example.com-prosody/key.pem";
  };
}
```
It also seems plausible to me that something could be made to work by repeating example.com in security.acme.extraDomains for other domains, but that presumably requires those other domains to work as well, and seems extremely fragile.

### Steps to reproduce

N/A; this is a feature request

## Technical details

* System: 16.09.1914.cbf3d03, though it also appears to apply to 17.03 and unstable)
* Nix version: 1.11.8
* Nixpkgs version: 16.09.1914.cbf3d03 (again, this also seems true in 17.03 and unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24731
