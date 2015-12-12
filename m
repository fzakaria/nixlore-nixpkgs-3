From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Sat, 12 Dec 2015 15:20:14 +0000
Message-ID: <11557.c164160786@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-164160786
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Have you considered my proposal? It won't need hundreds of new lines per file, just one addition each and an up to date `AUTHORS` file. As described above only new contributors have to be added to this file. A bot could check this and ask to add it to the PR. Due this message devs with merge rights will see that it is missing and can wait with the merge till it's fixed. We could even add a testcase to match `AUTHORS` against git log

> - "Copyright (c) 2003-2015 Eelco Dolstra and the NixOS and nixpkgs authors (see AUTHORS file)"
> - add an AUTHORS file inited with the current contributors from git
> - add a bot to inform new contributors to add themselves to the list

To fix the problem of not being sure about the legal state of each file we could add a header to each file saying that it is licensed under the conditions described in `COPYING`.

This really isn't that much overhead. It's 2 initial batch runs (for `AUTHORS` and the file headers) + new contributors have to insert their (or their company's) name in an alphabetical sorted list (with the bot remembering them to do so).
