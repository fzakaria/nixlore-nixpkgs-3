From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk: 10.12 -> 10.13 update
Date: Fri, 22 Nov 2019 17:05:49 +0000
Message-ID: <73744.c557613256@nixpkgs.nixlore.dev>
In-Reply-To: <73744@nixpkgs.nixlore.dev>
References: <73744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73744#issuecomment-557613256
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, upgrading the SDK version is usually a lot of work.

However luckily some digging, as described by the comments above, points me to the following url which still has the current version. Seems like something on Apple's side changed the location.
```
$ curl https://swscan.apple.com/content/catalogs/others/index-10.12-1.sucatalog | grep DevSDK
                        <string>https://swdist.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkm</string>
                        <string>http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg</string>
```
```
$ nix-build '<nix/fetchurl.nix>' --argstr url "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg" --argstr sha256 1sggc70rypqwcjwr7ciavw8sczwll16cwqxdxrbw7r2qvy3b0nhx --check
checking outputs of '/nix/store/lfm874mgb4pcl8zl6vfml128sa6nf0bw-DevSDK_OSX1012.pkg.drv'...
warning: rewriting hashes in '/nix/store/10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg'; cross fingers
/nix/store/10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg
```
