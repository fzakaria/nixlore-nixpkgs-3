From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove unnecessary uses of static ids
Date: Tue, 17 Mar 2015 04:52:57 +0000
Message-ID: <6843.c82104873@nixpkgs.nixlore.dev>
In-Reply-To: <6843@nixpkgs.nixlore.dev>
References: <6843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6843#issuecomment-82104873
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if a service doesn't write anything to disk (and therefore we assign a `uid` dynamically), but in a later update it _does_ start writing things to disk and we miss it during the update? I'd guess that most maintainers, when updating a package, don't actually review the code changes.

Wouldn't it be safer to just statically assign uids? Or are we running out of numbers or something?
