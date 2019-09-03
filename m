From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Tue, 03 Sep 2019 15:13:07 +0000
Message-ID: <67970.c527503776@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-527503776
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second glance, it appears that you may be hitting an open file limit on linux?  The container is then killed, but not unregistered, hence the above error.  There might be two bugs here.

```
Sep 02 21:17:03 targets-host container target101[2702]: [FAILED] Failed to start Nginx Web Server.
Sep 02 21:17:03 targets-host container target101[2702]: See 'systemctl status nginx.service' for details.
Sep 02 21:17:10 targets-host container target101[89675]: /nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash: /nix/store/nh6qsmg2vyzpyf3sykgr9m2dnblcp42m-unit-script-container_target101-post-start: Too many open files
```

Some reference material on file limits.
[1]: https://easyengine.io/tutorials/linux/increase-open-files-limit/
[2]: https://www.tecmint.com/increase-set-open-file-limits-in-linux/

You might be able to adjust the max file limit with the `boot.kernel.sysctl` nixos option.
