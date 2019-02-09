From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messed up interpreter paths in mariadb
Date: Sat, 09 Feb 2019 18:52:14 +0000
Message-ID: <43091.c462069632@nixpkgs.nixlore.dev>
In-Reply-To: <43091@nixpkgs.nixlore.dev>
References: <43091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43091#issuecomment-462069632
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ledettwy so I've patched this so it actually runs, but I'm not sure how to actually get it working.

I've created a user named foobar with a password blah and granted access to the test database, but running the program doesn't seem to work:

./mysqlaccess -u foobar -p blah -d test
mysqlaccess Version 2.06, 20 Dec 2000
By RUG-AIV, by Yves Carlier (Yves.Carlier@rug.ac.be)
Changes by Steve Harvey (sgh@vex.net)
This software comes with ABSOLUTELY NO WARRANTY.

Sorry,
An error occurred when trying to connect to the database
with the grant-tables:
* Maybe YOU do not have READ-access to this database?
* If you used the -U option, you may have supplied an invalid username?
  for the superuser?
* If you used the -U option, it may be possible you have to supply
  a superuser-password to, with the -P option?
* If you used the -P option, you may have supplied an invalid password?

Any idea what I'm doing wrong, or I just haven't fully fixed it?
