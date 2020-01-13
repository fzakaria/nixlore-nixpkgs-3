From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Mon, 13 Jan 2020 17:18:24 +0000
Message-ID: <75561.c573773223@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-573773223
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kwohlfahrt Well done for finding out about `nix-store --add-fixed` and changing the message. I've readded the files with:

```
~/downloads $ nix-store --add-fixed sha256 ./QuartusSetup-19.1.0.670-linux.run ./ModelSimSetup-19.1.0.670-linux.run
```

When building the derivation, I got no error as for the ModelSim setup `.run` file but only for Quartus. It's seems as if it's because the file names are different - mine is `./QuartusSetup-19.1.0.670-linux.run` and the expected filename is `QuartusLiteSetup-19.1.0.670-linux.run`. After renaming the file and running `nix-store --add-fixed` again, I tried building but the message came up again. Could you recheck please with Quartus' download on your end what is the filename that's used when you download the file?

Here are the files I have in my `/nix/store` right now:

```
$ ls -l /nix/store/*Quartus*
-r--r--r-- 1 root root 2701700693 Jan  1  1970 /nix/store/4yihv30am9640ixijz0ip7x4msnlwshx-QuartusSetup-19.1.0.670-linux.run
-rw------- 1 root root          0 Jan 13 19:06 /nix/store/9m7nc46lcrjhr74lag3h2j8wlxbibk6g-QuartusLiteSetup-19.1.0.670-linux.run.lock
-r--r--r-- 1 root root       1486 Jan  1  1970 /nix/store/gy4maz398wv3d8hrf3j95zrcddrrmlig-QuartusLiteSetup-19.1.0.670-linux.run.drv
-r--r--r-- 1 root root 2701700693 Jan  1  1970 /nix/store/pnn5bvcz7q6cp5zqf77b66csw0h4qn48-QuartusSetup-19.1.0.670-linux.run
-r--r--r-- 1 root root 2701700693 Jan  1  1970 /nix/store/svq7aag9lc5mmbp0rr00qfqwk38hmf3k-QuartusLiteSetup-19.1.0.670-linux.run
-r--r--r-- 1 root root       1486 Jan  1  1970 /nix/store/waznhb972qp8nfj2h70zqg61b7z9ps8a-QuartusLiteSetup-19.1.0.670-linux.run.drv
$ ls -l /nix/store/*ModelSim*
-r--r--r-- 1 root root 1047232539 Jan  1  1970 /nix/store/0bi68pph1sn7c1dgfg4d4dyvfglds1lv-ModelSimSetup-19.1.0.670-linux.run
-r--r--r-- 1 root root       1477 Jan  1  1970 /nix/store/ga6v7kmprbscabh98zwdkl6mvilh8qjw-ModelSimSetup-19.1.0.670-linux.run.drv
-r--r--r-- 1 root root       1477 Jan  1  1970 /nix/store/hj9gvpmzjszrcq5yndq6jjs8n7jrcdkl-ModelSimSetup-19.1.0.670-linux.run.drv
-r--r--r-- 1 root root 1047232539 Jan  1  1970 /nix/store/y75qnagk59qfhpc5sla83iv7g4jnxdb9-ModelSimSetup-19.1.0.670-linux.run
```
