From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloudclient build is failing on 16.03
Date: Thu, 28 Jul 2016 14:29:43 +0000
Message-ID: <17016.c235911808@nixpkgs.nixlore.dev>
In-Reply-To: <17016@nixpkgs.nixlore.dev>
References: <17016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17016#issuecomment-235911808
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I researched the problem a little and it turns out that on `nixos-16.03` the provided owncloud-client version is `1.7.1` released in Dec '14. Cherrypicking the commit `64585c24e1768ba0d0cc43043bd51de5512fe15e` (which updates `1.7.1` to `2.1.1`) fixes the problem.

However I don't know if this change is acceptable for 16.03 stable.
