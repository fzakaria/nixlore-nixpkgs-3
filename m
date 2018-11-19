From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: init at 2.8.3
Date: Mon, 19 Nov 2018 23:27:56 +0000
Message-ID: <50490.c440079835@nixpkgs.nixlore.dev>
In-Reply-To: <50490@nixpkgs.nixlore.dev>
References: <50490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50490#issuecomment-440079835
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compress/gzip` is the way to go, it can be done with an [io.Pipe](https://godoc.org/io#Pipe) to improve performance. It's pretty straightforward, I'll submit a PR tonight if @caffix hasn't gotten to it by then.

EDIT: since we are only reading the file (no writing) a pipe is not actually necessary.
