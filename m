From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Thu, 23 Apr 2020 09:06:27 +0000
Message-ID: <85823.c618279521@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-618279521
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `/usr/lib/locale/locale-archive` is bad for reproducibility. For example, it would cause a (non-sandbox) build to behave differently on a system that has  `/usr/lib/locale/locale-archive`.
