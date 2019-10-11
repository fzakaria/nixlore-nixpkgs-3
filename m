From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx's enableACME fails because of ACMEv1 EOL
Date: Fri, 11 Oct 2019 11:29:55 +0000
Message-ID: <70966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70966
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabling a new ACME site:

```
{
  "type": "urn:acme:error:unauthorized",
  "detail": "Account creation on ACMEv1 is disabled. Please upgrade your ACME client to a version that supports ACMEv2 / RFC 8555. See https://community.letsencrypt.org/t/end-of-life-plan-for-acmev1/88430 for details.",
  "status": 403
}
```

I *think* it would be fixed by an upgrade of simp_le

**To Reproduce**
Steps to reproduce the behavior:
1. add a new acme domain
2. nixos-rebuild switch

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nginx
# a list of nixos modules affected by the problem
module: nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70966
