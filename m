From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycairo: enable for python35
Date: Thu, 28 Apr 2016 23:57:29 +0000
Message-ID: <15034.c215596827@nixpkgs.nixlore.dev>
In-Reply-To: <15034@nixpkgs.nixlore.dev>
References: <15034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15034#issuecomment-215596827
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason the patches don't use the default patch phase is that they have to be applied inside the waf directory which doesn't have a deterministic name as far as I can see.
I didn't look further into waf so I can't tell if there's a parameter to set the name for the created directory but instead I used the "hack" that was already there.

I can take a closer look if we want to "clean this up" though :question:
