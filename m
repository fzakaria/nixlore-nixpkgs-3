From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Fri, 10 May 2019 08:05:25 +0000
Message-ID: <61142.c491198867@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-491198867
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's good that we're going to be explicit about which version is used, however, I don't think this is the right approach. 

In the past many expressions were modified to use `python2Packages` to indicate they are *not* compatible with Python 3, with the idea that we may eventually set `python = python3;`. 

The latter never happened and is unlikely to happen as well, however, by making the proposed change we may be taking a step backwards in identifying what packages can use Python 3.

Therefore, I think instead we should set `python = python3;` (in a temporary branch/job), identify what packages get broken by this, and use `python2Packages` for those.
