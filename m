From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyrsistent: init at 0.11.12
Date: Wed, 17 Feb 2016 13:36:50 +0000
Message-ID: <13064.c185206348@nixpkgs.nixlore.dev>
In-Reply-To: <13064@nixpkgs.nixlore.dev>
References: <13064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13064#issuecomment-185206348
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the tests `pytest` is used. The following works with Python 2.7 and 3.5.

```
    buildInputs = with self; [ six pytest hypothesis ] ++ optional (!isPy3k) modules.sqlite3;

    checkPhase = ''
      py.test
    '';
```
