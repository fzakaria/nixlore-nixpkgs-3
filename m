From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a function "fetchdir"
Date: Thu, 15 May 2014 13:25:41 +0000
Message-ID: <2600.c43208476@nixpkgs.nixlore.dev>
In-Reply-To: <2600@nixpkgs.nixlore.dev>
References: <2600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2600#issuecomment-43208476
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just:

```
src = /home/demo/libxxx;
```

Note that `fetchdir` only works if the builder has read access to the directory, which typically won't be the case if it's in your home directory.
