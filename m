From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Sat, 03 Jan 2015 12:56:16 +0000
Message-ID: <5542.c68594115@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-68594115
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to avoid this kind of import, it's hard to be accepted in nixos. I'm long thinking about multiple services, however right now I'm on vacation :) So this is my suggestion:
```
services.mysql.instances.<name> = ...
```
You can do this without the need for that kind of import. See nixos containers as an example. So `services.mysql` would be the default instance. In addition there will be also `services.mysql.instances.<name>`.

Not only, we can think of an helper function `multipleInstances = options: ...` which takes the service options, and creates a default instance plus the `.instances` thing.
