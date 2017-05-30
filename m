From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.graphite: chmod -R entire dataDir
Date: Tue, 30 May 2017 16:50:05 +0000
Message-ID: <26247.c304939428@nixpkgs.nixlore.dev>
In-Reply-To: <26247@nixpkgs.nixlore.dev>
References: <26247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26247#issuecomment-304939428
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

~~~
> ls -l /var/db/graphite                                                       ~
total 232
-rw-r--r-- 1 root     root          0 May 30 18:38 db-created
-rw-r--r-- 1 root     root     229376 May 30 18:38 graphite.db
-rw-r--r-- 1 root     root          0 May 30 18:38 index
drwxr-xr-x 3 graphite graphite   4096 May 30 18:38 log
drwx------ 6 graphite graphite   4096 May 30 18:39 whisper
~~~

After:

~~~
> ls -l /var/db/graphite                                                       ~
total 232
-rw-r--r-- 1 root     root          0 May 30 18:49 db-created
-rw-r--r-- 1 graphite graphite 229376 May 30 18:49 graphite.db
-rw-r--r-- 1 graphite graphite      0 May 30 18:49 index
drwxr-xr-x 3 graphite graphite   4096 May 30 18:49 log
drwx------ 2 graphite graphite   4096 May 30 18:49 whisper
~~~
