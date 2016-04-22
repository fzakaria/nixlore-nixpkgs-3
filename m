From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybrain added to python packages
Date: Fri, 22 Apr 2016 19:07:29 +0000
Message-ID: <14854.c213556749@nixpkgs.nixlore.dev>
In-Reply-To: <14854@nixpkgs.nixlore.dev>
References: <14854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14854#issuecomment-213556749
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NikolaMandic What libraries are you talking about?
`setup.py` lists only `scipy` as a dependency, which you correctly added to `propagatedBuildInputs`.
And you can use an archive as source by using fetchurl.
```
src = pkgs.fetchurl {
  url = "https://github.com/pybrain/pybrain/archive/${version}.tar.gz";
  sha256 = "<fill it in>";
};
```
