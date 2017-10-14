From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd batch command broken
Date: Sat, 14 Oct 2017 16:54:17 +0000
Message-ID: <12392.c336648261@nixpkgs.nixlore.dev>
In-Reply-To: <12392@nixpkgs.nixlore.dev>
References: <12392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12392#issuecomment-336648261
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue on NixOS 17.09. As a workaround the "at -b" command can be used instead.
```
$ batch
You do not have permission to use at.
```

"batch" is a shell script that runs "at". But it doesn't run the setuid-wrapped at /run/wrappers/bin/at, it runs the plain "at" binary owned by root with no setuid bit.
```
$ cat /run/current-system/sw/bin/batch
#!/nix/store/qp5fw57d38bd1n07ss4zxh88zg67c3vg-bash-4.4-p12/bin/sh -e
if [ "$#" -gt 0 ]; then
        echo batch accepts no parameters
        exit 1
fi
prefix=/nix/store/ri8bxf6n7h8ycx5mcsjn8p99qfy7s4vw-at-3.1.20
exec_prefix=${prefix}
exec ${exec_prefix}/bin/at -qb now
```

I think that's the key problem but I'm not sure why that breaks it. On Linux the setuid bit is ignored on interpreted programs, but the "batch" script isn't the program with the setuid bit, that's the NixOS setuid-wrapper. Perhaps it has to do with the usage of "exec"? I'm not sure.
