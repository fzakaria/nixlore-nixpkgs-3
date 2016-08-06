From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app: init at 0.4.0
Date: Sat, 06 Aug 2016 15:06:10 +0000
Message-ID: <17554.c238027725@nixpkgs.nixlore.dev>
In-Reply-To: <17554@nixpkgs.nixlore.dev>
References: <17554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17554#issuecomment-238027725
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen that the Travis build has failed with a checksum mismatch, but I do not understand why because on my machine `nix-prefetch-git` reports the checksum I have put in the `default.nix`:

```
 $ nix-prefetch-git --out ./foo https://github.com/Nitrokey/nitrokey-app.git 47fe44bc0a9ef42cb939443dbba45bf57837caae                  
Initialized empty Git repository in /tmp/git-checkout-tmp-NR2mO9V7/nitrokey-app-47fe44b/.git/
fatal: Invalid refspec '+refs/tags/v0.4^{}'
remote: Counting objects: 3536, done.
remote: Total 3536 (delta 0), reused 0 (delta 0), pack-reused 3536
Receiving objects: 100% (3536/3536), 19.74 MiB | 854.00 KiB/s, done.
Resolving deltas: 100% (2447/2447), done.
From https://github.com/Nitrokey/nitrokey-app
 * [new branch]      coverage   -> origin/coverage
 * [new branch]      coverity-scan -> origin/coverity-scan
 * [new branch]      debian     -> origin/debian
 * [new branch]      get_app_version_from_repository -> origin/get_app_version_from_repository
 * [new branch]      issue_33_sync_for_not_encrypted -> origin/issue_33_sync_for_not_encrypted
 * [new branch]      issue_prevent_make_install_dirty_the_root_filesystem -> origin/issue_prevent_make_install_dirty_the_root_filesystem
 * [new branch]      master     -> origin/master
 * [new branch]      progress_bar_dialog_remaining_time -> origin/progress_bar_dialog_remaining_time
 * [new branch]      release    -> origin/release
 * [new branch]      travis_update -> origin/travis_update
 * [new branch]      tray_test  -> origin/tray_test
 * [new tag]         v0.1       -> v0.1
 * [new tag]         v0.2       -> v0.2
 * [new tag]         v0.3.2     -> v0.3.2
 * [new tag]         v0.4       -> v0.4
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 47fe44bc0a9ef42cb939443dbba45bf57837caae
path is /nix/store/693nmz96vssgxsy18sadmp67pyfyhz16-nitrokey-app-47fe44b
git human-readable version is v0.4
Commit date is 2016-07-02 23:30:58 +0200
hash is 1r3xpwnk959iz1fhs3517v28sm27rpczdlc5k4d72ncch0lpfqzh
{
  url = "https://github.com/Nitrokey/nitrokey-app.git";
  rev = "47fe44bc0a9ef42cb939443dbba45bf57837caae";
  sha256 = "1r3xpwnk959iz1fhs3517v28sm27rpczdlc5k4d72ncch0lpfqzh";
}
```

Can someone shed some light on this?
