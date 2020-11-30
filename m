From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Mon, 30 Nov 2020 21:54:07 +0000
Message-ID: <59842.c736079239@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-736079239
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get to some conclusion

- what Python packages to include
- how to name the `nixpkgs` attributes with and without that set of packages, respectively

?

### what Python packages to include

I'd suggest to go with  the `python3-qgis` dependencies, i.e.

* dateutil
* future
* gdal
* httplib2
* jinja2
* lxml
* markupsafe
* matplotlib
* owslib
* plotly
* psycopg2
* pygments
* pyproj
* pyqt5
* pyqt5.qsci
* pyqt5.qtsql
* pyqt5.qtsvg
* pyqt5.qtwebkit
* requests
* sip
* six
* tz
* yaml

### how to name the `nixpkgs` attributes

As already mentioned, for the one including that Python package set, I'd go with just `qgis`.

Suggestions for the attribute for bare QGIS without that package set have been:

- `qgisMinimal`
- `qgisWithoutDeps`
- `qgisLight`

I feel none of them really get to the essence of what that derivation is (or, more importantly, what it isn't or hasn't). Maybe `qgisWithJustBarePython` would convey that? But that name would be kinda unwieldy.
