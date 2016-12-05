From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: add toKeyValue & mkKeyValueLine
Date: Mon, 05 Dec 2016 09:57:24 +0000
Message-ID: <20903.c264811862@nixpkgs.nixlore.dev>
In-Reply-To: <20903@nixpkgs.nixlore.dev>
References: <20903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20903#issuecomment-264811862
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't this be renamed to mkIniFile or something like that?

Ah, it creates  a key-value config file, `toINI` generates the ini files.
Hm, but not sure what a better name for that would be; maybe improve the docs?

The generators themselves are named `toX`, the exported helper functions `mkX`. All generators have the same calling convention (first argument configuration, second the data). Maybe the helpers should use a different naming scheme?
