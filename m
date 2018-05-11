From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Fri, 11 May 2018 08:50:17 +0000
Message-ID: <40149.c388303154@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-388303154
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we might need to just go back to patching it. Try reverting my commit & adding one for the file that needs it. Hopefully there are not too many more cases.

They're supposed to be used for everything that uses stdenv's compiler. Not sure what's going on here- it may be picking up /usr/bin/gcc somehow.
