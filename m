From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Sun, 21 Jun 2020 02:15:26 +0000
Message-ID: <49866.c647068785@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-647068785
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run (inspection tip from @energizah / `energizer` on IRC):

```
# PYTHONPATH=/nix/store/1fy23hzpll8kx160z1mb502bq7rrirzc-ceph-15.2.3/lib/python3.7/site-packages/ python3 -m site
sys.path = [
    '/root',
    '/nix/store/1fy23hzpll8kx160z1mb502bq7rrirzc-ceph-15.2.3/lib/python3.7/site-packages',
    '/nix/store/1fy23hzpll8kx160z1mb502bq7rrirzc-ceph-15.2.3/lib/python3.7/site-packages/ceph_volume-1.0.0-py3.7.egg',
    '/nix/store/1fy23hzpll8kx160z1mb502bq7rrirzc-ceph-15.2.3/lib/python3.7/site-packages/ceph-1.0.0-py3.7.egg',
    '/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python37.zip',
    '/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python3.7',
    '/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python3.7/lib-dynload',
    '/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python3.7/site-packages',
]
USER_BASE: '/root/.local' (doesn't exist)
USER_SITE: '/root/.local/lib/python3.7/site-packages' (doesn't exist)
ENABLE_USER_SITE: True
```

That looks like what it needs (putting `ceph-1.0.0-py3.7.egg` onto the path), but I don't understand why that's not in effect, and why it would be bad.

I can also see:

```
# cat /nix/store/1fy23hzpll8kx160z1mb502bq7rrirzc-ceph-15.2.3/lib/python3.7/site-packages/easy-install.pth 
./ceph_volume-1.0.0-py3.7.egg
./ceph-1.0.0-py3.7.egg
```

But I'm not sure what that does.
