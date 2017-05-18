From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Thu, 18 May 2017 18:18:23 +0000
Message-ID: <25609.c302498381@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-302498381
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any ideas what could be wrong here, I'm pretty sure it's related to NixOS:

`nbstripout` can be used with pipes:

```
cat somefile | nbstripout
```

However, this only works correctly with Python 2, not Python 3. With Python 3, the output is just empty as if it didn't receive anything from the pipe. However, if I run:

```
cat somefile | python -m nbstripout
```

it works correctly. Also, if I just run `nbstripout somefile`, it processes the file correctly. So it seems like nix does some wrapping to the executable which breaks the piping when running with Python 3. Any ideas?

Some more details here: https://github.com/kynan/nbstripout/issues/55
