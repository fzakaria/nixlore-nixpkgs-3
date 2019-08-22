From: "j-piecuch" <j-piecuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Thu, 22 Aug 2019 10:43:48 +0000
Message-ID: <63693.c523851015@nixpkgs.nixlore.dev>
In-Reply-To: <63693@nixpkgs.nixlore.dev>
References: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693#issuecomment-523851015
X-GitHub-Login: j-piecuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These all seem like sensible things to do, but I don't think they belong in `mkAliasOptionModule`.
`mkRenamedOptionModule` already issues a warning if the old option is used, and `mkChangedOptionModule` handles the use case where the new option has a different type.
So in the end, the purpose of `mkAliasOptionModule` seems to be the creation of a literal __alias__ of another option.
