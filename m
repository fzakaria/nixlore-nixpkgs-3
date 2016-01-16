From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : boot.cleanTmpDir = true makes login impossible
Date: Sat, 16 Jan 2016 05:28:44 +0000
Message-ID: <12375.c172159977@nixpkgs.nixlore.dev>
In-Reply-To: <12375@nixpkgs.nixlore.dev>
References: <12375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12375#issuecomment-172159977
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it.

```
boot.cleanTmpDir = true;
```

in configuration.nix. I think it was cleaning out /tmp after the sockets were being created.
The system should really wait until boot.cleanTmpDir has completed until the go ahead is given to start anything which needs to write into /tmp.

That being said; I am pretty happy because I can now run kde 5.
So the issue is a systemd service issue relating to boot.cleanTmpDir.
IMO boot.cleanTmpDir should really be a shutdown clean tmp dir instead. I can't think of any reasons to need to clean tmp at start up.
