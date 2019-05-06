From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: fix bad interaction with python3
Date: Mon, 06 May 2019 11:22:26 +0000
Message-ID: <60929.c489586641@nixpkgs.nixlore.dev>
In-Reply-To: <60929@nixpkgs.nixlore.dev>
References: <60929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60929#issuecomment-489586641
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pythonPath ? []: List of packages to be added into $PYTHONPATH. Packages in pythonPath are not propagated (contrary to propagatedBuildInputs).
```

Since `linkchecker` is an application and not a library, it shouldn’t propagate python libraries, so this looks like a reasonable change to make.
