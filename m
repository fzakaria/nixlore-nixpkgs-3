From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Sat, 27 Feb 2016 20:29:23 +0000
Message-ID: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: I suggest an issue label or combination of labels dedicated to security advisories (vulnerabilities and updates / patches).
## Describe your issue here

Nix is great, and as I use it more for hobby stuff, I'm thinking about using it at work ([KUMC medical informatics](http://www.kumc.edu/ea-mi/medical-informatics.html)) where we safeguard research data about a large collection of patients.

We have a few dozen linux servers; SLES in particular. We regularly apply SLES updates, so we get those updates whether we read their [SUSE Update Advisories](https://www.suse.com/support/update/) or not. For stuff we install on top of that, our general policy is to subscribe to security notices directly. For example:
- [Oracle Critical Patch Updates, Security Alerts and Third Party Bulletin](http://www.oracle.com/technetwork/topics/security/alerts-086861.html) esp. JDK/JRE updates
- [Apache Security Updates](https://httpd.apache.org/security_report.html)

I have been looking for something similar for nix packages. I sort of expected to see something on/near [NixOS support](https://nixos.org/nixos/support.html), but no joy. Then I stumbled across the [issues with the 1.severity: security label](https://github.com/NixOS/nixpkgs/labels/1.severity:%20security).

Stuff like #12437 on ffmpeg and #13506 on openssl are exactly what I'm looking for. But #7220 also bears that label, and it's more of a wide-ranging design discussion, not a particular vulnerability or update. It would work for me to filter out the "0.kind: enhancement" label or add "9.needs: package (update)" as a constraint, provided that emerges as the norm among the nix maintainers. An explicit link from [NixOS support](https://nixos.org/nixos/support.html) would be most helpful.

For reference, when I asked for reference information on the current list of labels, I learned about the [NixOS/Nixpkgs repository labels](http://comments.gmane.org/gmane.linux.distributions.nixos/18637) thread.

For inspiration, a few more lists I found while researching this request:
- [Debian security advisories](https://www.debian.org/security/)
- [Node.js security updates](https://nodejs.org/en/security/)

It seems conventional to document "how to report security issues" on the same page.
### Expected result

A security update policy on/near [NixOS support](https://nixos.org/nixos/support.html).
### Actual result

No clear security update norms.
### Steps to reproduce

Look at [NixOS support](https://nixos.org/nixos/support.html) and pages nearby.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13515
