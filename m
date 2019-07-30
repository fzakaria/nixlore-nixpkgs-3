From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Hardcode a second search class.
Date: Tue, 30 Jul 2019 08:31:26 +0000
Message-ID: <65584.c516321143@nixpkgs.nixlore.dev>
In-Reply-To: <65584@nixpkgs.nixlore.dev>
References: <65584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65584#issuecomment-516321143
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to do this instead, which will be more robust:
```
find -type f \( -name '*.so' -or -name '*.so.*' \) -exec ...
```
(Personally I would hardcode .so because that expression makes the whole thing unreadable.)
