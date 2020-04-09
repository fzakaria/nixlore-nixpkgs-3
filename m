From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Thu, 09 Apr 2020 17:49:46 +0000
Message-ID: <84189.c611662645@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-611662645
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you replace the content of  pkgs/servers/peertube/ in your PR with my whole pkgs/webapps/peertube folder, and replace `source` in default.nix with:
```
source = rec {
  version = "v2.1.1";
  name = "peertube-${version}";
  src = fetchFromGitHub {
    owner = "Chocobozzz";
    repo = "PeerTube";
    rev = "76f7b571c04c03ba422bd5790944fe80dbb24067";
    sha256 = "147gm1j657fkpv2ix1bmkhl7ld5h224q7hgdj9ffj3z14mqgk8hj";
    fetchSubmodules = true;
  };
};
```
Then it should work as intended :)
