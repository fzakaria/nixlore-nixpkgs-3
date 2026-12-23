From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glib-networking: glib-networking: denial of service via unbounded memory buffering during tls handshake
Date: Wed, 23 Dec 2026 14:48:46 +0000
Message-ID: <606491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606491
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4140)

## [CVE-2026-113623](https://tracker.security.nixos.org/suggestions/by-id/99613) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113623))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Glib-networking: glib-networking: denial of service via unbounded memory buffering during tls handshake**
A flaw was found in glib-networking. A remote attacker acting as a Transport Layer Security (TLS) peer can keep a connection in an active handshake state while continuously sending application data. Because incoming data buffered during the handshake is not size-limited, an attacker can cause unbounded memory growth, leading to process memory exhaustion and a denial of service.

### References

- [RHBZ#2465581](https://bugzilla.redhat.com/show_bug.cgi?id=2465581) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-113623 (`x_refsource_REDHAT`, `vdb-entry`)
- https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/239

### Additional comment
```
Fixed in 2.90.1

https://gitlab.gnome.org/GNOME/glib-networking/-/commit/03e2d810bff3354830180c972ce2d5e55616f254
```
## Affected packages

- `glib-networking` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glib-networking+in%3Atitle))
  - 2.90.0@master
  - 2.80.1@release-26.05
  - 2.90.0@release-26.11

## Affected package maintainers

@bobby285271, @nekowinston, @theCapypara, @jtojnar, @thunze

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606491
