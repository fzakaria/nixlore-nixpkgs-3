From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: less-475 upstream sha256 change
Date: Tue, 05 May 2015 15:23:25 +0000
Message-ID: <7706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7706
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a

> should have sha256 hash ‘1w7d10h6hzgz5zww8g4aja2fbl7xwx30vd07hcg1fcy7hm8yc1q2’, instead has ‘16703m6g5l97af3jwpypgac7gpmh3yjkdpqygf5a2scfip0hxm2g’

for the upstream "http://www.greenwoodsoftware.com/less/less-475.tar.gz".

This agrees with what I see if I manually download the file

```
$ wget -d http://www.greenwoodsoftware.com/less/less-475.tar.gz
$ nix-hash --flat --type sha256 --base32 less-475.tar.gz
16703m6g5l97af3jwpypgac7gpmh3yjkdpqygf5a2scfip0hxm2g
```

Not sure what has changed as I don't have the original.  Maybe 475 isn't a stable release point as it isn't actually listed on their [download page](http://www.greenwoodsoftware.com/less/download.html) (the last one listed is 471)?  I guess they could also have got hacked...?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7706
