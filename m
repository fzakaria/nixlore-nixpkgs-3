From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: add toKeyValue & mkKeyValueLine
Date: Mon, 05 Dec 2016 12:35:00 +0000
Message-ID: <20903.c264843293@nixpkgs.nixlore.dev>
In-Reply-To: <20903@nixpkgs.nixlore.dev>
References: <20903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20903#issuecomment-264843293
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's unlikely to be used from a different file, we might hide it in a let at the top.

Well, it’s used in the default implementation of the `mkKeyValue` config options, `mkKeyValueLine "="`. On second thought, it should probably be named `mkKeyValueDefault` instead, since `Line` sounds like it ends with `\n` .
