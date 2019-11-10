From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sun, 10 Nov 2019 20:55:05 +0000
Message-ID: <73077.c552233067@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552233067
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that implementation of `open` and `open64` doesn't check `O_TMPFILE` flag when it decides whether or not it should forward `mode` argument. Fixing that seems to solve the issue.
