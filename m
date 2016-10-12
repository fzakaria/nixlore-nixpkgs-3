From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 04:50:03 +0000
Message-ID: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See stuff at #17372 for more context.

This seems to be building healthily on my 10.11 and 10.12 boxes, but I'm still waiting for some of my usual test packages to build. I don't really expect it to work on machines pre 10.11, as I'd rather not put in the extra effort to test and support earlier platforms. It'll likely become easier as we progress in the stdenv design (once I get this all up and running again I'm documenting current design and plans) to support older versions, but for now we're sort of constrained by the impurity boundary.

I'm not too concerned about the mass darwin rebuild on master since it's completely broken on Sierra today. If El Capitan users feel strongly about it we can push this to staging instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19470
base-commit: da36847d925058fd86f027b64cc712c57be11ad8
