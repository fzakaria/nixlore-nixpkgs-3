From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch: 0.3.0 -> 0.3.1
Date: Thu, 16 Apr 2020 12:30:40 +0000
Message-ID: <85367.r394552113@nixpkgs.nixlore.dev>
In-Reply-To: <85367@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367#pullrequestreview-394552113
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for making the PR! I planned to make a PR for 4.0, but it's development is on hold for the moment due to lack of time. The only request I have is whether you could add/change:
```nix
{
  src = fetchFromGitHub {
    owner = "msteen";
    repo = "nix-prefetch";
    rev = version;
    sha256 = "1bjgs52x03wydh51zl4kn6j52qwhkqy3z6wl7mvq0g31lsg9gdx4";
    extraPostFetch = ''
      echo "SOURCE_DATE_EPOCH=$(stat -c %Y $out)" > $out/.env
    '';
  };

  configurePhase = ''
    set -a
    . .env
    set +a
  '';
}
```

Such that the date is actually incorporated properly in the manpage rather than having 01/01/1970. Please correct me if it can be done better.
