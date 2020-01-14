From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.7 venv fails to create a venv
Date: Tue, 14 Jan 2020 00:40:57 +0000
Message-ID: <77614.c573943244@nixpkgs.nixlore.dev>
In-Reply-To: <77614@nixpkgs.nixlore.dev>
References: <77614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77614#issuecomment-573943244
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip is special in venv, most other packages should work fine, also, the workflow is:

```
$ nix-shell -p python3Packages.virtualenv
$ virtualenv venv
...
$ source ./venv/bin/activate
```
