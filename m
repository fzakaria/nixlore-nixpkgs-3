From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override fontconfig
Date: Sun, 28 Sep 2014 16:20:27 +0000
Message-ID: <1827.c57090497@nixpkgs.nixlore.dev>
In-Reply-To: <1827@nixpkgs.nixlore.dev>
References: <1827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1827#issuecomment-57090497
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overriding of parts of config is no easy problem. For example, specified directories (fonts, cache) are used in the order they were specified, so one will typically want to add stuff before the defaults and not after them (or one may even want to remove/replace them).
