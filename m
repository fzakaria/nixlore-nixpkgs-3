From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pelican: Fix hash, disable broken tests
Date: Sun, 14 Feb 2016 13:30:14 +0000
Message-ID: <12983.c183889370@nixpkgs.nixlore.dev>
In-Reply-To: <12983@nixpkgs.nixlore.dev>
References: <12983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12983#issuecomment-183889370
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to reproduce this locally, I run into the following result:

```
$ nix-prefetch-zip https://github.com/getpelican/pelican/archive/3.6.3.tar.gz 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   125    0   125    0     0     77      0 --:--:--  0:00:01 --:--:--    91
100  756k  100  756k    0     0  33974      0  0:00:22  0:00:22 --:--:-- 39380
hash is 1sbnv8dvnlss3hx8bckq40mwk70y46ix422q7lhl8p3rqxsw7zma
path is /nix/store/qsivm49gjg919748d15iy6gf63nkyz45-3.6.3.tar.gz
1sbnv8dvnlss3hx8bckq40mwk70y46ix422q7lhl8p3rqxsw7zma
```

Wondering if travis might see a cached old version? Or if there is a way go get a different file from the same location due to another reason?
