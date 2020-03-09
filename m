From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP hyperopt: init at 0.2.3
Date: Mon, 09 Mar 2020 12:54:30 +0000
Message-ID: <82144.c596507668@nixpkgs.nixlore.dev>
In-Reply-To: <82144@nixpkgs.nixlore.dev>
References: <82144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82144#issuecomment-596507668
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the missing file issue disappeared. Now I get two main errors:

```
AttributeError: module 'bson' has no attribute 'BSON'
```

```
ImportError: You must install lightgbm and sklearn in order to use the ATPE algorithm. Please run `pip install lightgbm scikit-learn` and try again. These are not built in dependencies of hyperopt.
```

The first one is fine, I'll investigate the code.

The second is weird because I've put the packages in checkInputs:
https://github.com/NixOS/nixpkgs/pull/82144/files#diff-2020c7eb4c24313c689126b065cec464R77
