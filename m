From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: cleanup patchShebangs
Date: Tue, 22 Jan 2019 11:33:59 +0000
Message-ID: <54455.c456367976@nixpkgs.nixlore.dev>
In-Reply-To: <54455@nixpkgs.nixlore.dev>
References: <54455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54455#issuecomment-456367976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to https://github.com/NixOS/nixpkgs/issues/1424
Supporting it outside the sandbox is just practical. However letting it slip through 
our build can easily introduce impurity. For example a script might use `/usr/bin/env python` and then it depends on the user's PATH which python it gets. This is why also other linux distributions patch shebangs to point to the absolute interpreter instead of basing it on luck.
