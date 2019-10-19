From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Switch to system users
Date: Sat, 19 Oct 2019 12:28:19 +0000
Message-ID: <71055.c544138639@nixpkgs.nixlore.dev>
In-Reply-To: <71055@nixpkgs.nixlore.dev>
References: <71055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71055#issuecomment-544138639
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric Unfortunately, the command is not in my shell history anymore. I was able to reproduce it, so this one is pretty similar: `grep -R users.users nixos/modules -l | xargs grep -L isSystemUser | xargs grep -L 'uid *=' | xargs -o -n 1 vim`
It still requires a lot of manual work in vim, but that takes less than 10 minutes.

Idk about the PR prefix, maybe someone with more experience can help me out here
