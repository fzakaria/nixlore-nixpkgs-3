From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: avoid hard-coded requests version (use the nix package version)
Date: Thu, 22 Aug 2019 22:37:25 +0000
Message-ID: <67286.c524104043@nixpkgs.nixlore.dev>
In-Reply-To: <67286@nixpkgs.nixlore.dev>
References: <67286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67286#issuecomment-524104043
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that the requests library is faithful to SemVer according to https://2.python-requests.org/en/master/dev/philosophy/#semantic-versioning . So i think it's safe to do the `request<3`.

However, I also want to point out that the left side of the replace needs to match exactly each time they decide to bump it as well. It might be worth while to do just a sed -i replace line command like:
```
sed -i '/requests==/c\requests<3' requirements/base.txt
```
