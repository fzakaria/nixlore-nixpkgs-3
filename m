From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Thu, 15 Aug 2019 12:43:35 +0000
Message-ID: <63693.c521627565@nixpkgs.nixlore.dev>
In-Reply-To: <63693@nixpkgs.nixlore.dev>
References: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693#issuecomment-521627565
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`MkAliasOptionModule` *should not* be bidirectional. The reason for that is that one option input might be valid for the renamed option but the opposite might not be true, and the original option input might break if it were to be computed with the newly added value.

This matters if some module code needs time to migrate from one option name to another.
I suggest to close this issue
