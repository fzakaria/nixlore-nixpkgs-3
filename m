From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Thu, 12 Apr 2018 07:55:25 +0000
Message-ID: <38636.c380712557@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380712557
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, this round got the issue more attention and some excellent investigation, so maybe it was for the best? :grin:

Yes, I had the same idea but did not dare write it here :wink:.

As a bonus, here is an ASCII art of our epic mess. See how the staging/master sync merges reverted "git: 2.16.2 -> 2.16.3" ?

<pre>
hash | git version | commit message

* 281775bb1a0 2.16.3 git: 2.16.2 -> 2.16.3
| * 2ddba49f59c 2.17.0 git: fix perl libs path
| * ad076ff7ce5 2.17.0 git: 2.16.3 -> 2.17.0
| * 260194193c3 2.16.3 git: 2.16.2 -> 2.16.3
|/
*   ee6894ca129 **2.16.2** Merge staging into master
|\
| *   0aa59a08d65 2.17.0 Merge master into staging
| |\
| * | 2bb28e1f019 2.16.3 Revert "git: 2.16.3 -> 2.17.0"
| * | 3bd496faa88 2.17.0 git: 2.16.3 -> 2.17.0
| * | 2b29239eff3 2.16.3 Revert "git: 2.16.3 -> 2.17.0"
| * | dee77f7e433 2.17.0 git: 2.16.3 -> 2.17.0
| * | dcaea58eb72 2.16.3 git: 2.16.2 -> 2.16.3
* | | e4fd05449ed 2.16.2 git: revert "2.16.2 -> 2.17.0"
| |/
|/|
* | 5d65b4ebeb6 2.17.0 git: 2.16.2 -> 2.17.0
|/
* b34274d3638 2.16.2 git: 2.16.1 -> 2.16.2
<pre>
