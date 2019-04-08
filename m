From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aws-lambda-builders: init at 0.2.1
Date: Mon, 08 Apr 2019 03:08:19 +0000
Message-ID: <59089.c480667989@nixpkgs.nixlore.dev>
In-Reply-To: <59089@nixpkgs.nixlore.dev>
References: <59089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59089#issuecomment-480667989
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also looks like this shouldn't be built on `!=3.5.*` so we should use the `disabled` parameter to disable it for that interpreter version

```
disabled = isPy35
```

else build fails for `python35Packages.aws-lambda-builders`
```
aws-lambda-builders requires Python '>=2.7, !=3.0.*, !=3.1.*, !=3.2.*, !=3.3.*, !=3.4.*, !=3.5.*' but the running Python is 3.5.7
```

Edit: is coming from https://github.com/awslabs/aws-lambda-builders/blob/b811288dae4598abede2c1daa54cdfd3c5865301/setup.py#L49
