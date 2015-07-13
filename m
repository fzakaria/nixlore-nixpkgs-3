From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox extensions
Date: Mon, 13 Jul 2015 03:35:00 +0000
Message-ID: <8793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8793
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to install firefox with additional extensions / add-ons from my configuration file.
What is the default procedure to add plugins for applications available in the nixpkgs expressions? Do they have to be maintained manually? Keep in mind there are probably thousands of add-ons with constantly changing versions and checksums.

I wrote a little script that can be added to a build phase (e.g. `postInstall`). It automatically downloads & installs the extensions specified via an additional `extensions ? [ ]` function parameter.
The url attribute: 

``` sh
extension_urls = map (name: "https://addons.mozilla.org/firefox/downloads/latest/${name}/addon-${name}-latest.xpi") extensions;
```

The script:

``` bash
# download extensions and extract them to installation folder
for xpiurl in $extension_urls; do
  wget $xpiurl -O tmp.xpi
  id=$(unzip -qc tmp.xpi install.rdf | xmlstarlet sel \
      -N rdf=http://www.w3.org/1999/02/22-rdf-syntax-ns# \
      -N em=http://www.mozilla.org/2004/em-rdf# \
      -t -v \
      "//rdf:Description[@about='urn:mozilla:install-manifest']/em:id")
  mkdir -p $out/lib/browser/extensions/$id
  unzip tmp.xpi -d $out/lib/browser/extensions/$id
  rm tmp.xpi
done
```

See [installing extensions](http://kb.mozillazine.org/Installing_extensions) for more details.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8793
