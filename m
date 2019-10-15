From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible: add support for hcloud
Date: Tue, 15 Oct 2019 17:56:15 +0000
Message-ID: <71112.c542332027@nixpkgs.nixlore.dev>
In-Reply-To: <71112@nixpkgs.nixlore.dev>
References: <71112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71112#issuecomment-542332027
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being a noob but I don’t quite understand what you mean by listing the needed packages in the environment?

Do you mean something like this?

```bash
nix run nixpkgs.ansible nixpkgs.python3Packages.hcloud \
    -c ansible-inventory -i hcloud.yml --graph
```

If so, then it doesn’t seem to work, i.e. Ansible cannot find the hcloud package in its python path.
