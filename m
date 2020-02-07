From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Fri, 07 Feb 2020 01:46:58 +0000
Message-ID: <66366.c583196149@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-583196149
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer 

I got below results
```
>  python -m venv testenv    
                                                                                                  286ms
> ls -la /home/mudrii/testenv/bin/activate.csh                                                                                     1678ms
-r--r--r-- 1 mudrii users 1258 Feb  7 09:44 /home/mudrii/testenv/bin/activate.csh

>  source /home/mudrii/testenv/bin/activate.csh
~/testenv/bin/activate.csh (line 23): Missing end to balance this if statement
        if (`basename "VIRTUAL_ENV"` == "__") then
        ^
from sourcing file ~/testenv/bin/activate.csh
        called on standard input

source: Error while reading file “/home/mudrii/testenv/bin/activate.csh”
```
