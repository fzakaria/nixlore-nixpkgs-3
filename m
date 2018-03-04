From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Sun, 04 Mar 2018 06:47:10 +0000
Message-ID: <35557.c370206318@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-370206318
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this expression works. Tested it now, however there's a few drawbacks:

1. no more than 500 show entries can be used (it's a problem on flexget side it seems)
2. very likely the current sqlite dbs need to removed

What did I test?

Just basic functionality... adding a list of tv shows and auto-fetch them from rss feeds and store them in the designated folder(s).

I didn't test any direct interaction with transmission or deluge... neither tried to fetch from nzbs.

```
{ lib
, fetchFromGitHub
, python
, transmission
, deluge
, config
}:

with python.pkgs;

let

  sqlalchemy = callPackage (builtins.fetchurl "https://raw.githubusercontent.com/sjau/nix-expressions/master/sqlalchemy-1.1.10.nix") {};

in

buildPythonApplication rec {
  version = "2.13.0";
  name = "FlexGet-${version}";

  src = fetchFromGitHub {
    owner = "Flexget";
    repo = "Flexget";
    rev = version;
    sha256 = "014zfqr62q505sf3z7kfdqwyb1rfqw976b2fzcmddfh7q2i2nw3i";
  };

  doCheck = false;
  # test_regexp requires that HOME exist, test_filesystem requires a
  # unicode-capable filesystem (and setting LC_ALL doesn't work).
  # setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  postPatch = ''
    substituteInPlace requirements.txt \
      --replace "chardet==3.0.3" "chardet" \
      --replace "rebulk==0.9.0" "rebulk" \
      --replace "cherrypy==10.2.2" "cherrypy" \
      --replace "portend==1.8" "portend" \
      --replace "sqlalchemy==1.1.10" "sqlalchemy" \
      --replace "zxcvbn-python==4.4.15" "zxcvbn-python" \
      --replace "flask-cors==3.0.2" "flask-cors" \
      --replace "certifi==2017.4.17" "certifi" \
      --replace "apscheduler==3.5.0" "apscheduler" \
      --replace "path.py==10.3.1" "path.py" \
      --replace "tempora==1.8" "tempora" \
      --replace "cheroot==5.5.0" "cheroot" \
      --replace "six==1.10.0" "six" \
      --replace "aniso8601==1.2.1" "aniso8601" \
      --replace "flask==0.12.2" "flask" \
      --replace "guessit==2.1.4" "guessit" \
      --replace "werkzeug==0.12.2" "werkzeug" \
      --replace "pytz==2017.2" "pytz" \
      --replace "tzlocal==1.4" "tzlocal" \
      --replace "html5lib==0.999999999" "html5lib" \
      --replace "jinja2==2.9.6" "jinja2" \
      --replace "urllib3==1.21.1" "urllib3" \
      --replace "plumbum==1.6.3" "plumbum" \
      --replace "idna==2.5" "idna" \
      --replace "requests==2.16.5" "requests"
  '';

  checkPhase = ''
    export HOME=.
    py.test --disable-pytest-warnings -k "not test_quality_failures \
                                          and not test_group_quality \
                                          and not crash_report \
                                          and not test_multi_episode \
                                          and not test_double_episodes \
                                          and not test_inject_force \
                                          and not test_double_prefered \
                                          and not test_double \
                                          and not test_non_ascii"
  '';

  buildInputs = [ pytest mock vcrpy pytest-catchlog boto3 ];
  propagatedBuildInputs = [
    feedparser sqlalchemy pyyaml chardet
    beautifulsoup4 html5lib PyRSS2Gen pynzb
    rpyc jinja2 jsonschema requests dateutil
    pathpy guessit_2_0 APScheduler
    terminaltables colorclass
    cherrypy flask flask-restful flask-restplus
    flask-compress flask_login flask-cors
    pyparsing safe future zxcvbn-python
    werkzeug tempora cheroot rebulk portend
    aniso8601 babelfish certifi click futures idna itsdangerous markupsafe plumbum pytz six tzlocal urllib3 webencodings werkzeug zxcvbn-python
  ] ++ lib.optional (pythonOlder "3.4") pathlib
    # enable deluge and transmission plugin support, if they're installed
    ++ lib.optional (config.deluge or false) deluge
    ++ lib.optional (transmission != null) transmissionrpc;

  meta = {
    homepage = https://flexget.com/;
    description = "Multipurpose automation tool for content like torrents";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ domenkozar tari ];
#    broken = true; # as of 2018-02-09
  };
}
```
