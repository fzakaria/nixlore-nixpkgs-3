From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palemoon: 28.7.0 -> 28.7.1
Date: Sat, 21 Sep 2019 19:44:44 +0000
Message-ID: <69206.c533825298@nixpkgs.nixlore.dev>
In-Reply-To: <69206@nixpkgs.nixlore.dev>
References: <69206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69206#issuecomment-533825298
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Notification center" is for build-time notifications. [(I think)](https://github.com/MoonchildProductions/UXP/blob/a219152bddead6b34f40ae86217f39fbda91aab6/python/mozbuild/mozbuild/base.py#L367-L426)
There's an environment variable it checks before attempting to print anything, looking for other references to that environment variable within the code base on GitHub gives no further results:
```python
        moz_nospam = os.environ.get('MOZ_NOSPAM')
        if moz_nospam:
            return
```

I'm running a test build right now with that variable set. If it works, it should be enough right?
