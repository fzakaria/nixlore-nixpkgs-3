From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package: nltk data?
Date: Mon, 01 Apr 2019 10:27:12 +0000
Message-ID: <56094.c478524509@nixpkgs.nixlore.dev>
In-Reply-To: <56094@nixpkgs.nixlore.dev>
References: <56094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56094#issuecomment-478524509
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with `Nltk.download()` in a nix derivation is that that script is downloading files from multiple urls. Nix would need to know the hash of each archive being copied and be updated each time it changes. This would be tedious as it looks like there are many items. See here https://raw.githubusercontent.com/nltk/nltk_data/gh-pages/index.xml. But yes it is completely possible.
