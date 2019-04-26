From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] gzip and brotli for webapps
Date: Fri, 26 Apr 2019 21:21:30 +0000
Message-ID: <60230.c487205336@nixpkgs.nixlore.dev>
In-Reply-To: <60230@nixpkgs.nixlore.dev>
References: <60230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60230#issuecomment-487205336
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand the problem right, a function like this could be enough (untested)
```nix
{
compressAssets = drv: runCommand "${drv.name}-compressed" {} ''
cp -r ${drv} $out
chmod +w -R $out
find $out -type f -exec ${gzip}/bin/gzip '{}' \;
'';
}
```
You would then use `compressAssets foo` instead of `foo`.
