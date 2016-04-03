From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Force no undefined symbols in shared libraries by default
Date: Sun, 03 Apr 2016 14:50:51 +0000
Message-ID: <14379.c204992231@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379#issuecomment-204992231
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, bindnow forces symbols to resolve during load time, and we would want it during _link_ time already. (EDIT: I meant we want to _check_ that all symbols are resolvable during link/build time already, but it was probably clear.)
