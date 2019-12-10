From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lost git over ssh access to GitLab after update
Date: Tue, 10 Dec 2019 16:38:40 +0000
Message-ID: <74978.c564119993@nixpkgs.nixlore.dev>
In-Reply-To: <74978@nixpkgs.nixlore.dev>
References: <74978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74978#issuecomment-564119993
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that the key that was not working was present in `/var/gitlab/state/home/.ssh/authorized_keys` twice. (I don't know why …) GitLab was always managing the last occurrence of the key in this file … while ssh uses the first match it found. Therefore a key number was passed to gitlab, that gitlab didn't know about anymore.
Removing the first occurrence of the duplicate key manually solved the problem for me.
