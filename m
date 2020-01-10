From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Fri, 10 Jan 2020 15:53:33 +0000
Message-ID: <75561.c573092066@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-573092066
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought up until now I'll need a paid license in order to test this but it seems it's supposed to be possible to download the what's called ["standard" edition](https://fpgasoftware.intel.com/19.1/?edition=standard) of the `QuartusLiteSetup-${version}-linux.run` files and that's what the derivation is targeted at - the only requirement is to sign up for a free account. Here are my findings:

I downloaded these `.run` files and added them with `nix-store --add` (see my review about this) and I think because my `sha256sum` were different I still got the message that I need to put the ModelSim .run file in my `/nix/store/`. The shas seem to be different for the QuartusLiteSetup `.run` file as well:

```
$ ls -l /nix/store/4yihv30am9640ixijz0ip7x4msnlwshx-QuartusSetup-19.1.0.670-linux.run /nix/store/gy4maz398wv3d8hrf3j95zrcddrrmlig-QuartusLiteSetup-19.1.0.670-linux.run.drv
-r--r--r-- 1 root root 2701700693 Jan  1  1970 /nix/store/4yihv30am9640ixijz0ip7x4msnlwshx-QuartusSetup-19.1.0.670-linux.run
-r--r--r-- 1 root root       1486 Jan  1  1970 /nix/store/gy4maz398wv3d8hrf3j95zrcddrrmlig-QuartusLiteSetup-19.1.0.670-linux.run.drv
$ ls -l /nix/store/y75qnagk59qfhpc5sla83iv7g4jnxdb9-ModelSimSetup-19.1.0.670-linux.run /nix/store/hj9gvpmzjszrcq5yndq6jjs8n7jrcdkl-ModelSimSetup-19.1.0.670-linux.run.drv /nix/store/0bi68pph1sn7c1dgfg4d4dyvfglds1lv-ModelSimSetup-19.1.0.670-linux.run.lock
-rw------- 1 root root          0 Jan 10 17:47 /nix/store/0bi68pph1sn7c1dgfg4d4dyvfglds1lv-ModelSimSetup-19.1.0.670-linux.run.lock
-r--r--r-- 1 root root       1477 Jan  1  1970 /nix/store/hj9gvpmzjszrcq5yndq6jjs8n7jrcdkl-ModelSimSetup-19.1.0.670-linux.run.drv
-r--r--r-- 1 root root 1047232539 Jan  1  1970 /nix/store/y75qnagk59qfhpc5sla83iv7g4jnxdb9-ModelSimSetup-19.1.0.670-linux.run

```
