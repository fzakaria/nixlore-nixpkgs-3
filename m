From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Mon, 21 Mar 2016 22:16:40 +0000
Message-ID: <13913.c199513435@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913#issuecomment-199513435
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, introducing luajitPackages was a bit optimistic. Travis shows that some packages don't work with luajit. For example, lua-zlib links with -llua which AFAIK is not required when using luajit. I'll revert this change.
