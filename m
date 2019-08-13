From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Tue, 13 Aug 2019 02:40:33 +0000
Message-ID: <66534.r274038069@nixpkgs.nixlore.dev>
In-Reply-To: <66534@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#pullrequestreview-274038069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your python package should look something like this:

```
with python3Packages; buildPythonPackage rec {
  pname = "rivalcfg";
  version = "3.6.0";

  src = fetchFromGitHub {
    owner = "flozz";
    repo = "rivalcfg";
    rev = "v${version}";
    sha256 = "1xfaxc2qhbgi46m8ihhcgk9xfgkrvaqk0fhfav13378cihhdwwpn";
  };

  propagatedBuildInputs = [ hidapi ];

  checkInputs = [ pytest ];

  checkPhase = "pytest";

  meta = with stdenv.lib; {
    description = "Small CLI utility program that allows you to configure SteelSeries Rival gaming mice";
    license     = licenses.wtfpl;
  };
}
```
