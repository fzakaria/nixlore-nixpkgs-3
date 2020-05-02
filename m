From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Sat, 02 May 2020 22:39:41 +0000
Message-ID: <86494.c623024864@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-623024864
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim first of all, Thank you so much to help me debug it.

I think this issue from Spool/zeek could not be created.

![image](https://user-images.githubusercontent.com/21156405/80893707-8e0f5880-8c89-11ea-91d8-faa10248a4af.png)
invalid `Spool/zeek` hardlink to `logs/current`

**It did not generate Zeek directory under Spool dir**
- let us look at the zeekctl testing what it did.
>  Create Zeek's working directory, chdir to that dir, and create rotated logs
mkdir $ZEEKCTL_INSTALL_PREFIX/spool/zeek
cd $ZEEKCTL_INSTALL_PREFIX/spool/zeek
cat > ${origtestlog} << _EOF_
 This is a test zeekctltest.log
_EOF_
- Start process.
>  verify that these files don't already exist before the start command runs
test ! -e $ZEEKCTL_INSTALL_PREFIX/spool/zeek
test ! -e $ZEEKCTL_INSTALL_PREFIX/spool/stats.log
zeekctl start > start.out
 the start command creates some files (these are NOT created by zeek itself)
while read line; do
    test -e $ZEEKCTL_INSTALL_PREFIX/$line
done << EOF
spool/zeek/.cmdline
spool/zeek/.env_vars
spool/zeek/.pid
spool/zeek/.startup
spool/zeek/stderr.log
spool/zeek/stdout.log

- On Debian OS I got all of the outputs in here.
**Valid Zeek directory and hard link.**
![image](https://user-images.githubusercontent.com/21156405/80893843-cc594780-8c8a-11ea-9470-650e6c0f666b.png)
![image](https://user-images.githubusercontent.com/21156405/80893890-1c380e80-8c8b-11ea-946b-fac763c7bcdd.png)
