From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Tue, 19 May 2015 16:29:59 +0000
Message-ID: <7771.c103580244@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-103580244
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geerds Thanks for your comment.

I updated the PR with my latest fixes. 

Here is my workflow:
1) take the patches and rebase them onto channel-unstable
2) Add `services.taskserver.enable = true;` to my configuration
3) Try to build the system with `nixos-rebuild build-vm -I nixpkgs=/my/nixpkgs/repo`

Points I have to do:
- [x] Fix the build. I cannot build because depdenencies fail to build (I don't know why, though)
- [ ] Tests: I don't even know how to write tests (I didn't even know there is a way to test services...)
- [ ] Tests: I'm not really familiar with the whole certificate stuff. I guess we should add tests for taskwarrior with ca-cert stuff, but I guess I cannot do this on my own, sorry!
- [ ] Changelog.

---

Edit: Just because it comes up again and again: Yes, this is WIP. Yes, I have commits which need to be squashed. And yes, I will do this, but I will do this when things are _ready_.
