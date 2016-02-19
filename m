From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: poor man's nix-option via package argument names
Date: Fri, 19 Feb 2016 23:25:31 +0000
Message-ID: <13132.c186449049@nixpkgs.nixlore.dev>
In-Reply-To: <13132@nixpkgs.nixlore.dev>
References: <13132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13132#issuecomment-186449049
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tool would be able to reuse current arguments of the function that `makeOverridable` saves (that's the thing that allows you to do `foo.override { bar = "baz"; }` -- it needs to remember old arguments to override them partially!) -- so after a little modification to `makeOverridable` we would be able to reuse this information in the tool.
