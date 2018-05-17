From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos activation: update-users-groups.pl memory leak
Date: Thu, 17 May 2018 06:46:06 +0000
Message-ID: <40632.c389762424@nixpkgs.nixlore.dev>
In-Reply-To: <40632@nixpkgs.nixlore.dev>
References: <40632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40632#issuecomment-389762424
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to be the next proximate cause:
```
# ls -alh /etc/shadow     
-rw------- 1 root root 285M May 17 06:08 /etc/shadow 
```

The file is full of duplicates entries for root, either empty or duplicates of the users.users.root.passwordFile i am using
