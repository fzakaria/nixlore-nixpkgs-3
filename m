From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Vagrant: 1.8.1 -> 1.8.4
Date: Sat, 16 Jul 2016 19:24:27 +0000
Message-ID: <16944.c233146637@nixpkgs.nixlore.dev>
In-Reply-To: <16944@nixpkgs.nixlore.dev>
References: <16944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16944#issuecomment-233146637
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR and it works, but I think the fix for 1.8.4 is pretty simple. Perhaps you could do it?

1: I looked at the build output and saw:
```
post-installation fixup
chmod: cannot access '/nix/store/ywiw6qzdlnw8zryk1il8fhb9ya4fs4fv-vagrant-1.8.4/opt/vagrant/embedded/gems/gems/bundler-1.12.0/lib/bundler/templates/Executable': No such file or directory
```
that means it is in our build script:
- https://github.com/siddharthist/nixpkgs/blob/9b3c75f73d0b41a14b27f4951088e498bd8cba5e/pkgs/development/tools/vagrant/default.nix#L100
- https://github.com/siddharthist/nixpkgs/blob/9b3c75f73d0b41a14b27f4951088e498bd8cba5e/pkgs/development/tools/vagrant/default.nix#L105

2: I looked at the diff for the project: https://github.com/mitchellh/vagrant/compare/018cbc6550d8df061d69ebd12a43333594908e98...bedaeee and saw they specifically locked down bundler to 1.12.5

So, I think all you need to do is fix those two lines in our expression. Would you mind?

---

Reviewed 1 of 1 files at r1.
Review status: all files reviewed at latest revision, all discussions resolved, some commit checks failed.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16944#-:-KMp9452VJH_N71C00f9:-577673902)_
