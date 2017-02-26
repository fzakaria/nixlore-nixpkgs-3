From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Sun, 26 Feb 2017 17:50:34 +0000
Message-ID: <14874.c282573367@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-282573367
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here. Using `wget` to get the files manually works. If cloudfront is being used, investigate whether and when cloudfront ever rejects a request, because that's what appears to happen. 

I can imagine the following happens: a "new" user downloads a lot of packages and in response CloudFront thinks it's under attack. It records all the meta-data of the request, puts it in a database and if you do the exact same thing again within some predescribed time, it will cancel those requests.

I might be completely wrong, but this would most likely not happen if CloudFront wasn't in the middle of all of it.  

```
*** Downloading ‘https://cache.nixos.org/nar/0b29cgs0p3n4n1layrb822z67r5pxi0pbap42f5f157awj6b4bba.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/9vppxhy96ggiys1v8rrk09czzl143ck7-kde-wallpapers-high-resolution-4.14.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 
/nix/store/5cpnwwnasypdi7p0av6qbaf52y99gmdz-xz-5.2.2-bin/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of ‘https://cache.nixos.org/nar/0b29cgs0p3n4n1layrb822z67r5pxi0pbap42f5f157awj6b4bba.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/9vppxhy96ggiys1v8rrk09czzl143ck7-kde-wallpapers-high-resolution-4.14.3’ from any binary cache
```
