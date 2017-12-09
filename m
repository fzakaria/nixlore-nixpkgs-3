From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: update to latest and add arguments
Date: Sat, 09 Dec 2017 18:08:17 +0000
Message-ID: <32511.c350494939@nixpkgs.nixlore.dev>
In-Reply-To: <32511@nixpkgs.nixlore.dev>
References: <32511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32511#issuecomment-350494939
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep the date as the version, otherwise it is more difficult for the users and maintainers to know how old is the package. I understand the inconvenience, but it is already overridable with:
```nix
cataclysm-dda-git.overrideAttrs (attrs: {
  name = "cataclysm-dda-git";
  src = fetchFromGitHub {
    owner = "CleverRaven";
    repo = "Cataclysm-DDA";
    rev = "?";
    sha256 = "?";
  };
})
```
