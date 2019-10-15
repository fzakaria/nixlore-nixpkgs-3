From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible: add support for hcloud
Date: Tue, 15 Oct 2019 18:24:17 +0000
Message-ID: <71112.c542343035@nixpkgs.nixlore.dev>
In-Reply-To: <71112@nixpkgs.nixlore.dev>
References: <71112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71112#issuecomment-542343035
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So rather than installing Ansible with 

```nix
{ environment.systemPackages = [ ansible ]; }
```

add it to Python environment:

```nix
{ environment.systemPackages = [ (python3.withPackages (ps: with ps; [ ansible ])) ]; }
```

along with whatever you need to depend on.

If so, works for me, thanks!
