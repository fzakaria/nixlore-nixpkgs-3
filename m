From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: Fix default extraOptions
Date: Fri, 20 Dec 2019 13:17:40 +0000
Message-ID: <76054.c567921289@nixpkgs.nixlore.dev>
In-Reply-To: <76054@nixpkgs.nixlore.dev>
References: <76054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76054#issuecomment-567921289
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it doesn't matter here since I don't think imwheel has any options that could need escaping (as of now anyways)

I think there is still valid argument that allowing this will teach folks to expect this format to work across services. Then in cases where service really does need to have arguments escaped they would shoot their foot expecting this format to work. I would rather guide towards single consistent behaviour apliable to all cases and avoid fragmentation of different behaviour which I belive is already a bit complicated to manage in nixpkgs.

TL;DR: after thinking about it I think I was wrong and you're right.
