From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Wed, 22 Apr 2020 07:56:46 +0000
Message-ID: <70754.c617616352@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#issuecomment-617616352
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly, sorry. I meant moving the new changes to the respective `package: init at version`.
You can do this by doing

1. a soft reset to `HEAD~`, 
2. committing each change separately,
3. interactive rebase (`git rebase -i`) in which you reorder the commits and use the `fixup` action to merge the new change with the `package: init` commit.

The idea is that the history of a PR (like fixing mistakes) shouldn't be preserved when merged into master.
