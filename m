From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 12:41:37 +0000
Message-ID: <85026.c615222462@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615222462
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, with my last big update, I changed how `php.withExtensions` and `php.buildEnv` handle extensions: they now take a function with two arguments - one which contains all currently enabled extensions and one which contains the set of all extensions.

So
```
phpPackage = master.php.withExtensions (e: with e; [ pdo ]);
```
would be written as
```
phpPackage = master.php.withExtensions (_: e: with e; [ pdo ]);
```
or, if you want to build one which builds on the previous one
```
phpPackage =
  master.php.withExtensions
    (enabled: extensions:
      enabled ++ [ extensions.pdo ]);
```
and, if you later want that PHP build, but want to add `pdo_sqlsrv`
```
phpPackage2 =
  phpPackage.withExtensions
    (enabled: extensions:
      enabled ++ [ extensions.pdo_sqlsrv ]);
```

This means that you always get the right extensions for your version of PHP. It even works if you apply an override which changes the version or build options of PHP in between.

I still have to update the documentation to reflect this, of course.

I realize that it's not very clear from my last update post - sorry about that; I wrote half of it before making this change and the rest after, so yeah.. :sweat_smile:
