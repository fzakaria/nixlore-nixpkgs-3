From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMetadataCheckHook: list installed module on failure
Date: Sun, 27 Dec 2026 20:21:26 +0000
Message-ID: <608179.c8129609742@nixpkgs.nixlore.dev>
In-Reply-To: <608179@nixpkgs.nixlore.dev>
References: <608179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608179#issuecomment-8129609742
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for improving the error message!

If you don't mind, I have some nits / thoughts:

> ```
> No package metadata was found for pypi-mirror
> The following distributions were installed instead:
>   python-pypi-mirror 5.2.1
> This usually means that the derivation's pname [...]
> ```

* The version number is noise, isn't it?
* Can we get the _expected_ vs _actual_ names closer together? Right now I think they're too far away from eachother. Think of assertion messages or failures in unit test frameworks?

How about

```
Expected: pypi-mirror
Found:    python-pypi-mirror
```

or `Expcted 'FOO' but found 'BAR'`?

I'm also thinking about whether to show where the values "expected" and "found" values originate. If we explicitly say where the values come from, the last line can probably be made more concrete and not so vague/generic.
