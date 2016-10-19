From: "jnsaff" <jnsaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On OSX python package breaks on upgrade
Date: Wed, 19 Oct 2016 15:17:00 +0000
Message-ID: <19691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19691
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On OSX packages python-2.7.12 and python-2.7.12-bootstrapped-pip-8.1.2 get confused. One can manually request python-2.7.12 but on nix-env --upgrade it gets automatically upgraded to python-2.7.12-bootstrapped-pip-8.1.2 which is actually pip only and does not provide python.
### Steps to reproduce

Jaanuss-MacBook-Pro:~ jaanus$ nix-env -q

Jaanuss-MacBook-Pro:~ jaanus$ which python
/usr/bin/python

Jaanuss-MacBook-Pro:~ jaanus$ nix-env -i python
installing ‘python-2.7.12-bootstrapped-pip-8.1.2’

Jaanuss-MacBook-Pro:~ jaanus$ which python
/usr/bin/python

Jaanuss-MacBook-Pro:~ jaanus$ nix-env -e python-2.7.12-bootstrapped-pip-8.1.2
uninstalling ‘python-2.7.12-bootstrapped-pip-8.1.2’

Jaanuss-MacBook-Pro:~ jaanus$ nix-env -q

Jaanuss-MacBook-Pro:~ jaanus$ nix-env -i python-2.7.12
installing ‘python-2.7.12’

Jaanuss-MacBook-Pro:~ jaanus$ which python
/Users/jaanus/.nix-profile/bin/python

**Jaanuss-MacBook-Pro:~ jaanus$ nix-env -u
upgrading ‘python-2.7.12’ to ‘python-2.7.12-bootstrapped-pip-8.1.2’**

Jaanuss-MacBook-Pro:~ jaanus$ which python
/usr/bin/python

Jaanuss-MacBook-Pro:~ jaanus$
## Technical details
- System: macOS Sierra 
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre91860.124f25b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19691
