From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Fri, 17 Apr 2020 07:54:38 +0000
Message-ID: <84189.c615101610@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-615101610
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hrm. Any idea why the peertube instance would randomly try to write to the store?

He periodically tries to upgrade youtube-dl (which makes sense since it is a software that changes often and needs to stay up to date). In normal system it would just update the file, but here it will result in trying to write in the store. I planned to patch it to symlink to /var/lib but didn’t take the time to
