From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: avoid hard-coded requests version (use the nix package version)
Date: Thu, 22 Aug 2019 19:21:37 +0000
Message-ID: <67286.r278635154@nixpkgs.nixlore.dev>
In-Reply-To: <67286@nixpkgs.nixlore.dev>
References: <67286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67286#pullrequestreview-278635154
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` doesn't rebuild anything

I'm a little weary since we don't have tests, but it's unlikely that those tests would do much anyway since requests package does network I/O.

However, it might be good to have an assertion that the "requests" package is less than 3. Something like `assert lib.versionOlder ${requests.version} "3"`. But at the point we may as well just do
```
substituteInPlace requirements/base.txt --replace "requests==2.20.1" "requests<3"
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
