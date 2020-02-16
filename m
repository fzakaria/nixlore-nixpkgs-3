From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.spyder broken
Date: Sun, 16 Feb 2020 23:38:49 +0000
Message-ID: <80083.c586768900@nixpkgs.nixlore.dev>
In-Reply-To: <80083@nixpkgs.nixlore.dev>
References: <80083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80083#issuecomment-586768900
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look @FRidh.

> did you run into any issues with code completions with 3.3.x?

I don't use Spyder standalone, it's a component of cq-editor which I maintain. But even in cq-editor, I still don't use code completion. So I can't shed any light on what the Spyder devs mean when they write:
```
    # This is here until Jedi 0.15+ fixes completions for
    # Numpy and Pandas
    'jedi==0.14.1',
```

I couldn't find and issues discussing the Jedi problems in either Spyder or Jedi, and python-language-server uses Jedi and was passing tests specifically with numpy and pandas, so I patched the version requirement for nixpkgs in my PR. 

But I've chased my tail in a complete circle anyway. Turns out cq-editor doesn't work with Spyder 4.x, so I would have to leave Spyder 3.x in nixpkgs. So reverting to 3.3.x is a good solution to me. 

Do you want to revert it or should I do it in my PR?

Note that spyder-kernels would need to be reverted as well. https://github.com/spyder-ide/spyder/blob/47e0d1dc1486755602a5800a90aa964b23bd3e0a/setup.py#L241
