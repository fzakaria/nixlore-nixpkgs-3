From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Wed, 30 May 2018 03:03:15 +0000
Message-ID: <41196.c393015415@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#issuecomment-393015415
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have liked to use `nix-shell -p python.withPackages` as a shebang but I suppose it won't work.
I've cherry-picked https://github.com/NixOS/nixpkgs/pull/40426 and ran  `sudo nix-shell -p python '(linuxPackagesFor my_lenovo_kernel).bcc my_lenovo_kernel.dev` (my_lenovo_kernel being a custom kernel). Is that the correct way to get bcc as a package ?
Then I successfully started the bcc hello world.
```

nix-shell:/home/teto/testbed]# python hello_world.py
      python3.6m-1781  [003] ....  5249.621283: 0: Hello, World!
              sh-18805 [000] ....  5249.627813: 0: Hello, World!
              sh-18805 [000] ....  5249.627883: 0: Hello, World!
      python3.6m-1781  [003] ....  5254.626520: 0: Hello, World!
              sh-18808 [000] ....  5254.632796: 0: Hello, World!
              sh-18808 [000] ....  5254.632863: 0: Hello, World!

```
