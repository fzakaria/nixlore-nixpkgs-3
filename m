From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Specifying a trailing-slash-less path with nginx alias feature results in path traversal error
Date: Sat, 25 Apr 2020 22:22:34 +0000
Message-ID: <86025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86025
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

~~When specifying a path literal (ie. something that will be stored in the Nix store) for the `services.nginx.virtualHosts.<name>.locations.<name>.alias` option, the following kind of error will be produced on build:~~

Original issue description was wrong, see comments below.
```
==================== Results ===================

>> Problem: [alias_traversal] Path traversal via misconfigured alias.
Description: Using alias in a prefixed location that doesn't ends with directory separator could lead to path traversal vulnerability.
Additional info: https://github.com/yandex/gixy/blob/master/docs/en/plugins/aliastraversal.md
Pseudo config:

server {
        server_name haless.cryto.net;

        location /knex-mirror {
                alias /nix/store/8xzzvw74q5sp2nv347a138gjg3j4rh46-knex-mirror;
        }

        location /shadow {
                alias /nix/store/m00i6nkgnmf454h98dyxpmrvn8cvqsj6-shadow-generator;
        }
}

==================== Summary ===================
Total issues:
    Unspecified: 0
    Low: 0
    Medium: 2
    High: 0
```
**To Reproduce**
Steps to reproduce the behavior:

Have a config that looks something like this:
```nix
{
	services.nginx = {
		enable = true;
		virtualHosts = {
			"haless.cryto.net" ={
				locations."/shadow" = {
					alias = ./sources/shadow-generator;
				};
				locations."/knex-mirror" = {
					alias = ./sources/knex-mirror;
				};
			};
		};
	};
}
```
**Expected behavior**

Configuration should work, and automatically append a `/` if needed.

**Screenshots**

N/A

**Additional context**

N/A

**Notify maintainers**

@thoughtpolice @raskin @fpletz @globin

**Metadata**
N/A, this happens in a Morph deployment for Linux x86_64. Module and package originate from current 20.03 (95b9c99f6d09).

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86025
