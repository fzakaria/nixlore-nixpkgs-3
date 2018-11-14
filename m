From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Chromium build optimizations
Date: Wed, 14 Nov 2018 01:47:37 +0000
Message-ID: <49797.c438507098@nixpkgs.nixlore.dev>
In-Reply-To: <49797@nixpkgs.nixlore.dev>
References: <49797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49797#issuecomment-438507098
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just run a build with this PR and everything seems to work. I wonder about `symbol_level=0`, though. It makes around 40K of difference:
```
± ls -l /nix/store/sy8d74lm4l9azhy6x9yxdm3qlji61iip-chromium-70.0.3538.102/libexec/chromium/chromium
-r-xr-xr-x 1 root root 229089912 Jan  1  1970 /nix/store/sy8d74lm4l9azhy6x9yxdm3qlji61iip-chromium-70.0.3538.102/libexec/chromium/chromium
± ls -l /nix/store/yw7b922zp0q1lh5ibcpwy1ns4ky5x89v-chromium-70.0.3538.102/libexec/chromium/chromium
-r-xr-xr-x 1 root root 229047072 Jan  1  1970 /nix/store/yw7b922zp0q1lh5ibcpwy1ns4ky5x89v-chromium-70.0.3538.102/libexec/chromium/chromium
```

Could this affect crash reports in an way? (not that we seem to get any)
