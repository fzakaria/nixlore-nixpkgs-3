From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Template::VMethods versions before 3.107 for Perl expose private object members to templates via hash virtual methods
Date: Wed, 23 Dec 2026 14:39:50 +0000
Message-ID: <606443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606443
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4097)

## [CVE-2026-155044](https://tracker.security.nixos.org/suggestions/by-id/97344) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155044))

**Template::VMethods versions before 3.107 for Perl expose private object members to templates via hash virtual methods**
Template::VMethods versions before 3.107 for Perl expose private object members to templates via hash virtual methods.

Template::VMethods implements the virtual methods that templates call on variables.

Template Toolkit refuses template access to members whose names start with an underscore or a dot. The hash virtual methods, including keys, values, each and item, do not apply that rule to an object, and return its private members. Hash slices and import had the same gap.

A template author can read fields an object keeps private by this convention, such as password hashes or tokens.

### References

- https://metacpan.org/release/ATOOMIC/Template-Toolkit-3.107/changes (`release-notes`)
- https://github.com/abw/Template2/commit/396aeabe754f485f09180baf1565855dd22e7297.patch (`patch`)
- https://github.com/abw/Template2/commit/4b039aeb1c84cca9ae3adc0a086ad405d3312f1e.patch (`patch`)
- https://github.com/abw/Template2/commit/f2945d016b40536c71f94f29dcaf6b73ad70e394.patch (`patch`)

## Affected packages

- `perlPackages.TemplateToolkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.TemplateToolkit+in%3Atitle))
  - 3.106@master
  - 3.106@release-26.05
  - 3.106@release-26.11
- `perl5Packages.TemplateToolkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.TemplateToolkit+in%3Atitle))
  - 3.106@master
  - 3.106@release-26.05
  - 3.106@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606443
