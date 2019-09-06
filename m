From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerd and docker problems
Date: Fri, 06 Sep 2019 11:47:46 +0000
Message-ID: <66455.c528823148@nixpkgs.nixlore.dev>
In-Reply-To: <66455@nixpkgs.nixlore.dev>
References: <66455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66455#issuecomment-528823148
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps docker's files got in a bad state. Try
```
systemctl stop docker
mv /var/lib/docker /var/lib/docker-backup
systemctl start docker
```
