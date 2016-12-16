From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 10:35:01 +0000
Message-ID: <21150.c267565321@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267565321
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for elaborated response! I see now; well, let's then indeed link it to `/etc`.  You can do it with `environment.etc`; let's then point nscd there too, just for consistency. Don't forget `restartTriggers` so that systemd services will be restarted when configuration file changes.

On December 16, 2016 1:25:47 PM GMT+03:00, Alexander Kahl <notifications@github.com> wrote:
>e-user commented on this pull request.
>
>
>
>> @@ -39,7 +41,11 @@ stdenv.mkDerivation {
>       --without-semanage
>       --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*}
>       --with-ldb-lib-dir=$out/modules/ldb
>-      --with-nscd=${glibc.bin}/sbin/nscd
>+      ${lib.optionalString (nscdConfig != null) ''
>+        --with-nscd=${glibc.bin}/sbin/nscd
>+        --with-nscd-conf=${nscdConfig}
>
>Ha, I was exactly asking myself what the _proper_ way to do this would
>be - so I let nscd create a symlink for its current configuration file
>in `/etc` and just point SSSD at its absolute path..?
>
>I can elaborate on the SSSD-nscd specific bit. SSSD queries whether
>nscd is running (`--with-nscd`) and will additionally inspect its
>active configuration file (`--with-nscd-conf`). If it's not running, it
>won't do anything. If it is running and the configuration file doesn't
>disable passwd,  group, netgroup and services caching, it will print a
>warning to syslog because it essentially breaks SSSD.
>
>In case you're interested about the details, it's defined in
>`src/monitor.c`:
>```c
>    /* Warn if nscd seems to be running */
>    ret = check_file(NSCD_SOCKET_PATH,
>                     -1, -1, S_IFSOCK, S_IFMT, NULL, false);
>    if (ret == EOK) {
>        ret = sss_nscd_parse_conf(NSCD_CONF_PATH);
>
>        switch (ret) {
>            case ENOENT:
>                sss_log(SSS_LOG_NOTICE,
>                 "NSCD socket was detected. NSCD caching capabilities "
>                  "may conflict with SSSD for users and groups. It is "
>                  "recommended not to run NSCD in parallel with SSSD, "
>                  "unless NSCD is configured not to cache the passwd, "
>                        "group, netgroup and services nsswitch maps.");
>                break;
>
>            case EEXIST:
>                sss_log(SSS_LOG_NOTICE,
>                 "NSCD socket was detected and seems to be configured "
>                        "to cache some of the databases controlled by "
>                       "SSSD [fpasswd,group,netgroup,services]. It is "
>                  "recommended not to run NSCD in parallel with SSSD, "
>                      "unless NSCD is configured not to cache these.");
>                break;
>
>            case EOK:
>            DEBUG(SSSDBG_TRACE_FUNC, "NSCD socket was detected and it "
>                        "seems to be configured not to interfere with "
>                            "SSSD's caching capabilities\n");
>```
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/21150

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
