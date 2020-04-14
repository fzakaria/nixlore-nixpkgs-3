From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: remove deprecated perl version, init python version at 2.14.1
Date: Tue, 14 Apr 2020 20:47:27 +0000
Message-ID: <85238.r393283254@nixpkgs.nixlore.dev>
In-Reply-To: <85238@nixpkgs.nixlore.dev>
References: <85238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85238#pullrequestreview-393283254
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, they unfortunately mispackaged this as well for python3:
```
  ERROR: Could not find a version that satisfies the requirement enum34 (from linode-cli==2.14.1) (from versions: none)
  ERROR: No matching distribution found for enum34 (from linode-cli==2.14.1)
```
their METADATA:
```
Requires-Python: >=2.7
Requires-Dist: PyYAML
Requires-Dist: colorclass
Requires-Dist: enum34
```
enum34 should only be required if python<3.4
