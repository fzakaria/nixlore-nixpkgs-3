From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: user fcron tasks do not have PATH set correctly
Date: Mon, 14 Jan 2019 09:55:39 +0000
Message-ID: <53931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53931
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I define an user fcron task in NixOS, the path is only set "/usr/bin:/bin". This results in even simple bash scripts failing to run as fcron task.

### Steps to reproduce

1. Enable fcron service in NixOS configuration.
~~~
services.fcron.enable = true;
~~~
2. Create a simple fcron task to observe the path

~~~ 
@mail(false) 1 echo $PATH >> /home/vmandela/log.txt
~~~

This simply shows the path as

~~~
/usr/bin:/bin
~~~

I have a few questions.

1. Is this the expected behvaiour ?
2. If this is the expected behaviour, what should one do to get PATH variable set correctly for the user in the fcron tasks ? Is there a single system shell file one could source? (or) do the components of $PATH need to be setup manually?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53931
