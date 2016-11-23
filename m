From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: disable HTTP/2 support
Date: Wed, 23 Nov 2016 01:10:36 +0000
Message-ID: <20639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20639
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Most services like cache.nixos.org and nginx httpd servers are much slower serving files using HTTP/2 with curl/nghttp2. The reason is unknown but it's just annoying.

If you use `curl --http1.1` the downloads are fast but with `curl --http2` they are slow. nghttp2 ships with a download tool which yields the same performance as `curl --http2`. Using a HTTP/2 capable browser like Chromium you can observe fast download speeds.

###### Benchmarks

```
$ nix-shell -p nghttp2 curl
$ time curl --http2 https://hydra.mayflower.de/nar/rhxyhz1pj949njsdyqfbh5hnbynns9z3-openttd-1.6.1 > /dev/null
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 18.7M    0 18.7M    0     0  1440k      0 --:--:--  0:00:13 --:--:-- 1309k

real    0m13.324s
user    0m0.258s
sys     0m0.145s

$ time curl --http1.1 https://hydra.mayflower.de/nar/rhxyhz1pj949njsdyqfbh5hnbynns9z3-openttd-1.6.1 > /dev/null
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 18.7M    0 18.7M    0     0  4687k      0 --:--:--  0:00:04 --:--:-- 4693k

real    0m4.098s
user    0m0.215s
sys     0m0.109s

$ time nghttp https://hydra.mayflower.de/nar/rhxyhz1pj949njsdyqfbh5hnbynns9z3-openttd-1.6.1 > /dev/null

real    0m12.874s
user    0m0.134s
sys     0m0.100s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20639
base-commit: f01dd648f5253e5bdc439e7369349015af42b5c5
