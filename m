From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcgiwrap: fix build with gcc7
Date: Sun, 11 Mar 2018 12:31:12 +0000
Message-ID: <36766.c372111846@nixpkgs.nixlore.dev>
In-Reply-To: <36766@nixpkgs.nixlore.dev>
References: <36766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36766#issuecomment-372111846
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I prefer your approach. Patching the one occurence of the error seems better than ignoring it alltogether. And when upstream decides to fix it on the next release, applying the patch will probably fail and the patch will be removed (whereas the `-Wno-error` will probably be kept indefinately because nobody has reason to remove it).
