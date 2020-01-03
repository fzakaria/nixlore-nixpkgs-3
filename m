From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive 2019 .enc vs. pdftex.map inconsistency with ebgaramond
Date: Fri, 03 Jan 2020 10:11:55 +0000
Message-ID: <76826.c570527947@nixpkgs.nixlore.dev>
In-Reply-To: <76826@nixpkgs.nixlore.dev>
References: <76826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76826#issuecomment-570527947
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

So it turns out that the `--syncwithtrees` flag makes `updmap` not re-generate the map file. (I'm unsure from the documentation what exactly this flag is supposed to do.) Removing it makes it work correctly, and that generates font maps with many other changes, too.

Pull request forthcoming.
