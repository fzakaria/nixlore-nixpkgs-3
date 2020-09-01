From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limesurvey: file upload fails
Date: Tue, 01 Sep 2020 19:10:08 +0000
Message-ID: <86087.c685075796@nixpkgs.nixlore.dev>
In-Reply-To: <86087@nixpkgs.nixlore.dev>
References: <86087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86087#issuecomment-685075796
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note:

this does not help:

```
        "php_admin_value[upload_tmp_dir]" = "${stateDir}/tmp";
        "php_admin_value[soap.wsdl_cache_dir]" = "${stateDir}/tmp";
        "php_admin_value[opcache.lockfile_path]" = "${stateDir}/tmp";
```

i still get the error:

>An error occurred uploading your file. This may be caused by incorrect permissions for the application /tmp folder.

there is no single `/tmp` in phpinfo anymore...

where the hell does `/tmp` come from???

adding `/tmp` to this makes no difference:
```
    systemd.tmpfiles.rules = [
      "d /tmp 0777 ${user} ${group} - -"
      "d ${stateDir} 0750 ${user} ${group} - -"
      "d ${stateDir}/tmp 0750 ${user} ${group} - -"
    ];
```

another idea was that they might use `sys_get_temp_dir()`, so i set it

`"php_admin_value[sys_temp_dir]" = "${stateDir}/tmp";`

again same error

i updated to the latest minor version (3.23.0+200813), but it does not solve the problem

OK, going deeper. from watching PHP with strace, i think with `/tmp` they actualy mean `/var/lib/limesurvey/tmp`

```
lstat("/var/lib/limesurvey/tmp", {st_mode=S_IFDIR|0750, st_size=4096, ...}) = 0
lstat("/var/lib/limesurvey", {st_mode=S_IFDIR|0750, st_size=4096, ...}) = 0
lstat("/var/lib", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
lstat("/var", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
getpid()                                = 922
openat(AT_FDCWD, "/var/lib/limesurvey/tmp/phpRRkKES", O_RDWR|O_CREAT|O_EXCL, 0600) = 5
```
does it want to write in the nix store?
```
rename("/var/lib/limesurvey/tmp/phpNTxFfU", "/nix/store/gdv8nq1bjqm2gqa798xs7iysy656zd61-limesurvey-3.23.0+200813/share/limesurvey/upload/themes/survey/generalfiles/EfnxmnFXsAYPznq.jpeg") = -1 EXDEV (Invalid cross-device link)
stat("/var/lib/limesurvey/tmp/phpNTxFfU", {st_mode=S_IFREG|0600, st_size=1585118, ...}) = 0
lstat("/nix/store/gdv8nq1bjqm2gqa798xs7iysy656zd61-limesurvey-3.23.0+200813/share/limesurvey/upload/themes/survey/generalfiles/EfnxmnFXsAYPznq.jpeg", 0x7ffe086587d0) = -1 ENOENT (No such file or directory)
```
Here a full trace: https://gist.github.com/davidak/aca78ba4ab6c64beb4092619b401e9bc
Filename was `SparenGoldPK_Header_tablet_970x340.jpg`
