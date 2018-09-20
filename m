From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Thu, 20 Sep 2018 02:16:54 +0000
Message-ID: <46139.c423017513@nixpkgs.nixlore.dev>
In-Reply-To: <46139@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#issuecomment-423017513
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can do this these things.

Use: `buildInputs = python3.withPackages (ps: with ps; [ psycopg2 ]);`

Then inside the `installPhase`:
```
mkdir -p "$out/${python3.sitePackages}"
cp __init__.py "$out/${python3.sitePackages}"
cp load-gnaf.py "$out/${python3.sitePackages}"
cp psma.py "$out/${python3.sitePackages}"
cp -r postgres-scripts "$out/${python3.sitePackages}"
```
The `load-gnaf.py` still loads `postgres-scripts` relatively here: https://github.com/minus34/gnaf-loader/blob/master/load-gnaf.py#L276-L279

We still need something in `bin` to be `load-gnaf` I'm guessing? How should that be done? Like this?
```
sed \
  -i \
  '1s;^;#!/usr/bin/env python\n;' \
  "$out/${python3.sitePackages}/load-gnaf.py"
chmod u+x,g+x,o+x "$out/${python3.sitePackages}/load-gnaf.py"
makeWrapper \
  "$out/${python3.sitePackages}/load-gnaf.py" \
  $out/bin/load-gnaf \
  --set PATH '${stdenv.lib.makeBinPath [ postgis ]}'
```
Or maybe instead:
```
cat <<EOF > $out/bin/load-gnaf
#!/usr/bin/env sh
exec ${python3.interpreter} "$out/${python3.sitePackages}/load-gnaf.py"
EOF
chmod u+x,g+x,o+x $out/bin/load-gnaf
wrapProgram 
makeWrapper \
  $out/bin/load-gnaf \
  --set PATH '${stdenv.lib.makeBinPath [ postgis ]}'
```
