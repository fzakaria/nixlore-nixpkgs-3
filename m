From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Tue, 17 Sep 2019 22:28:13 +0000
Message-ID: <68488.c532426762@nixpkgs.nixlore.dev>
In-Reply-To: <68488@nixpkgs.nixlore.dev>
References: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488#issuecomment-532426762
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be good if can avoid patching like this. These patches usually end up breaking between version updates. I think we might be able to just add `$out/lib` to RPATH for `$out/lib/libxmlsec.*` and `$out/bin/xmlsec`, and put that in the postInstal...
