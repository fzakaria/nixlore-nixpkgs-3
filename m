From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The service interface should abide by the principle of least privilege
Date: Wed, 13 Apr 2016 02:14:06 +0000
Message-ID: <14645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14645
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The problem

Currently, services default to running as root with unlimited network & file system access. Service authors must actively take away capabilities, which is error prone and requires extensive knowledge of systemd directives. Writing least privilege services requires the most effort, it should be the other way around.
## The solution

The solution is two-fold:
1. Default to least privilege. `User=nobody`, enable `ProtectHome`, `PrivateTmp`, and ideally also `PrivateNetwork` and `PrivateDevices`. We WANT stuff to break if the author hasn't taken the time to enumerate what the service actually needs.
2. Expose common options for defining privileges/capabilities.
    Examples: `capabilities = [ "mknod" "net_admin" ]`, `privateTmp = true`
## How to get there
1. Documentation: add a section in the manual about writing services, with helpful tips, things to consider & systemd directives
2. Slowly introduce new options and migrate existing services to least privilege

Eventually, all existing services should be least privilege and all new services default to least privilege.
## See also

https://wiki.archlinux.org/index.php/DeveloperWiki:Security#Service_Isolation contains useful information and links to further reading about service isolation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14645
