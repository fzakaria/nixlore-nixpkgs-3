From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible fails to run in `nix-shell`, when other package (`yq`) is also a dependency.
Date: Mon, 17 Sep 2018 18:54:27 +0000
Message-ID: <46789.c422129668@nixpkgs.nixlore.dev>
In-Reply-To: <46789@nixpkgs.nixlore.dev>
References: <46789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46789#issuecomment-422129668
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is kind of awkward, but I don't think there is really an easy fix.

As a workaround, reseting PYTHONPATH should work:

```
nix-shell --pure -p ansible yq --run 'PYTHONPATH= ansible --version'
```
