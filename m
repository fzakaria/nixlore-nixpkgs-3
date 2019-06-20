From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycategories: init at 1.2.0
Date: Thu, 20 Jun 2019 19:53:15 +0000
Message-ID: <63503.c504159931@nixpkgs.nixlore.dev>
In-Reply-To: <63503@nixpkgs.nixlore.dev>
References: <63503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63503#issuecomment-504159931
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I'm not familiar with gitlab support with nix, IIRC github is supported because there's ways to pull down tarballs, not sure if you can do the same with gitlab.

@dmvianna you're correct that it will "mess up" your commit history, but github handles it's fairly well i would just do something simjlar to:
```
git rebase HEAD~4 -i # you will be given a list of the commits and how to edit them
# specifically, pick the oldest commit in this case, and then squash the others
# once you save, you will be given another prompt to write the new commit message
git push dmvianna pycategories-1.1.0 --force
```
