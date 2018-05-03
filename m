From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gcc7: Removed java as a target language
Date: Thu, 03 May 2018 13:15:38 +0000
Message-ID: <39917.c386291511@nixpkgs.nixlore.dev>
In-Reply-To: <39917@nixpkgs.nixlore.dev>
References: <39917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39917#issuecomment-386291511
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I I think I have it correct now, here's what I did:
```
 ✘  ~/d/nixpkgs   gcc7-nojava   git checkout upstream/staging
Note: checking out 'upstream/staging'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by performing another checkout.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -b with the checkout command again. Example:

  git checkout -b <new-branch-name>

HEAD is now at edc9258e6ec Merge pull request #39897 from r-ryantm/auto-update/dbus
 ~/d/nixpkgs  ➦ edc9258e6ec    git cherry-pick 5ece3d8f19e73a8bac9dc99e1409fbbb21e6ddbe
[detached HEAD 3641b35baee] gcc7: Removed java as a target language
 Date: Thu May 3 13:20:42 2018 +0200
 1 file changed, 8 insertions(+), 59 deletions(-)
 ~/d/nixpkgs  ➦ 3641b35baee    git checkout -b gcc7-nojava-fix 
Switched to a new branch 'gcc7-nojava-fix'
 ~/d/nixpkgs   gcc7-nojava-fix   git push origin gcc7-nojava-fix 
```
The result can be found here: https://github.com/NixOS/nixpkgs/compare/staging...Synthetica9:gcc7-nojava-fix

Should I PR that onto staging? (cc @xeji)
