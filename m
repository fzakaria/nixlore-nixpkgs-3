From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Thu, 18 Jun 2020 18:42:55 +0000
Message-ID: <85023.c646240607@nixpkgs.nixlore.dev>
In-Reply-To: <85023@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#issuecomment-646240607
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably should have caught this in the initial review: Is this really a library? 

It is a wsgi application. That is, uwsgi starts a special python interpreter, and then *imports* ihatemoney. So for all intents and purposes, it is a library.

Regarding patching, I had a quick look, and have no idea what happens.
And regarding waiting, current version of ihatemoney is also affected.

I'll try and see if it still works if I disable this test in the coming days.
