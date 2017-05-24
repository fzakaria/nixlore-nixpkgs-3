From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Wed, 24 May 2017 13:44:58 +0000
Message-ID: <25985.c303728027@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303728027
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I mean what we have discussed. Let's again consider different cases when we use `NIX_PROGRAM_NAME` and unset both it and `NIX_PYTHONPATH` after reading to avoid env polution:

1. scipt calls itself via `sys.argv[0]` -- covered as environment variables would be set again by wrappers;
2. script reimports itself in Python (but not from `/bin`) -- covered as `sys.argv[0]` and `sys.path` will already be modified;
3. script runs another one in `/libexec` -- we need to wrap script in `libexec` but then it should be okay;
4. script _imports_ another one in `/libexec` -- same as (2);
5. script sometimes runs something from the same path and sometimes imports it -- ...why would one do that? Either way we'll need patching then.

So it seems that we can move to `NIX_PROGRAM_NAME` and finally drop sed-patching (it may help with (5) so we could leave the `magicalSedExpression` for those cases if there are any). I could certainly miss some case though, the world of Python is a world of wonders :D
