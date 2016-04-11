From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: init at 2016-04-08
Date: Mon, 11 Apr 2016 08:25:45 +0000
Message-ID: <14533.c208225223@nixpkgs.nixlore.dev>
In-Reply-To: <14533@nixpkgs.nixlore.dev>
References: <14533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14533#issuecomment-208225223
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks much better :-)
Tests don't seem to be run, while they do exist in the repository (and are spread all over the repo). I could find in the code that apparently they (try to) use nose for this.
Could you add

```
buildInputs = with pythonPackages; [ nose ];

checkPhase = ''
  nosetests
'';
```

You might need to use instead

```
checkPhase = ''
  nosetests $out
'';
```
