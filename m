From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperopt: init at 0.2.2
Date: Thu, 27 Feb 2020 23:49:32 +0000
Message-ID: <74783.c592235928@nixpkgs.nixlore.dev>
In-Reply-To: <74783@nixpkgs.nixlore.dev>
References: <74783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74783#issuecomment-592235928
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is weird since it seems like they should be distributing that file over pypi. That gives the next test failure however, which is due to a newer numpy version and some numerical instability:

I believe they would have to list the file(s) in their MANIFEST.in or list it as a data_dir in their `setup.py`. 

A lot of packages just assume you're going to pull down their wheel and blindly install what you get from pypi.
