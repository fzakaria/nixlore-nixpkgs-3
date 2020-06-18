From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: installed git hook should have full path to binary
Date: Thu, 18 Jun 2020 17:13:58 +0000
Message-ID: <77638.c646186036@nixpkgs.nixlore.dev>
In-Reply-To: <77638@nixpkgs.nixlore.dev>
References: <77638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77638#issuecomment-646186036
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong because Git hooks are not GC roots. So any store path referenced from hooks can be garbage-collected at any time.
