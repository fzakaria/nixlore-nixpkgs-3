From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 17:15:11 +0000
Message-ID: <41419.c394176744@nixpkgs.nixlore.dev>
In-Reply-To: <41419@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#issuecomment-394176744
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji without `pbr` I get the following error when running the executable:
```
→ ./result/bin/jirashell
Traceback (most recent call last):
  File "/nix/store/7avd8qcqkrzcvjd62c15pwxmiwb1iyn5-python3.6-jira-1.0.15/bin/.jirashell-wrapped", line 8, in <module>
    from jira.jirashell import main
  File "/nix/store/7avd8qcqkrzcvjd62c15pwxmiwb1iyn5-python3.6-jira-1.0.15/lib/python3.6/site-packages/jira/__init__.py", line 4, in <module>
    from pbr.version import VersionInfo
ModuleNotFoundError: No module named 'pbr'
```
Regarding `sphinx`: I guess we can remove this.
I'm currently investigating (and tend to switch to a git-based build to run the test suite as well *if possible*)
