From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopengl: fix runtime shared library loading failure with 3.1.4
Date: Mon, 03 Feb 2020 20:33:40 +0000
Message-ID: <79154.c581605220@nixpkgs.nixlore.dev>
In-Reply-To: <79154@nixpkgs.nixlore.dev>
References: <79154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79154#issuecomment-581605220
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this could be upstreamed:
```
    substituteInPlace OpenGL/platform/ctypesloader.py \
      --replace "filenames_to_try = []" "filenames_to_try = [name]"
```
from your comment it seems that they went away from this approach. I'm not sure how name is derived, but I'm assuming checking 1 additional item wouldn't hurt too much.

not a blocker, stuff like this happens all the time.
