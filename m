From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Wed, 17 Jun 2020 17:18:12 +0000
Message-ID: <85023.c645507843@nixpkgs.nixlore.dev>
In-Reply-To: <85023@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#issuecomment-645507843
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I can reproduce the test failure when I rebase on master.
A git bisect indicates that it's caused by 86990d60071a3be8ea25d2ad2f79a0ba096331b6     pythonPackages.wtforms: 2.1 -> 2.3.1
and apparently ihatemoney only supports 2.2.1: https://github.com/spiral-project/ihatemoney/commit/53dae96bdbfcf09f4cef56afda8a7ad567458eeb

I wonder what is the way to go from there.
