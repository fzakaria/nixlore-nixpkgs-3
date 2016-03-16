From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement `systemd.services.<name>.createDirs`
Date: Wed, 16 Mar 2016 22:40:46 +0000
Message-ID: <2189.c197588760@nixpkgs.nixlore.dev>
In-Reply-To: <2189@nixpkgs.nixlore.dev>
References: <2189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2189#issuecomment-197588760
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, don't we just want to copy the same module set as other popular configuration management systems have? E.g. in Puppet, you have:

https://docs.puppetlabs.com/puppet/latest/reference/type.html#file . When I see NixOS configuration management it sort of feels like one still needs to build all the basics before getting to the real work. 

From a UI point of view something like the following: 

```
dir."/exports/foo".status = "present";
dir."/exports/foo".owner = "alice";
```

seems to be the way to go. The advantages of this is that it leverages well known terminology and seems to be fairly consistent with how NixOS already does configuration.
