From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Thu, 02 Mar 2017 18:09:56 +0000
Message-ID: <19862.c283732486@nixpkgs.nixlore.dev>
In-Reply-To: <19862@nixpkgs.nixlore.dev>
References: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-283732486
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've upgraded from `16.09` to `master` and i couldn't use `su` anymore:

```
➜  ~ su
Password: 
su: Authentication failure
➜  ~ which su   
/run/current-system/sw/bin/su
```

but running a different `su` tool:

```
➜  ~ /run/wrappers/bin/su 
Password: 
root@lenovo-t530>
```

using the other binary it is working again as a quick solution! 

thanks @domenkozar
