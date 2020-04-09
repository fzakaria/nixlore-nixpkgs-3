From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Thu, 09 Apr 2020 07:55:27 +0000
Message-ID: <84783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I thought that others might find this service definition handy! I'll use it whether we land it in the tree or not.

###### Things done

I added a k3s service with a few options that I personally find handy.

Note that this is my first nixos module, so it's _very_ likely I'm missing something I should do. I don't know if I need to do more for docs, or if there's more testing I need to do.

I would definitely appreciate any pointers for stuff I might have missed or should do for a new module. If there's an exemplary pull request I could mimic, I'd be happy to take inspiration from that.

###### Testing done
I tested this on my nixos machine with the following config:
```
  services.k3s.enable = true;
  services.k3s.role = "server";
  services.k3s.docker = true;
```
With that configuration, running `sudo k3s kubectl get pod` and such worked as I'd expect.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84783
base-commit: 1d20b2872ffac15ed363cef822ba72428a98b220
