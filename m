From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Thu, 06 Feb 2020 20:10:49 +0000
Message-ID: <66366.c583087608@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-583087608
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> ls -la /home/mudrii/testenv/bin/activate.csh                                                                                                                                                         
-r--r--r-- 1 mudrii users 1258 Feb  6 23:19 /home/mudrii/testenv/bin/activate.csh
```
it's probably trying to execute the file, but there's only read permissions. 

are you able to do `source /home/mudrii/testenv/bin/activate.csh`?

EDIT: if it is execute permissions, you could do `chmod +x /home/mudrii/testenv/bin/activate.csh` and that should fix it
